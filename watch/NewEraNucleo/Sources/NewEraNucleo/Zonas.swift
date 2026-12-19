import Foundation

/// Fechas civiles sin calendario (días desde 1970-01-01, proléptico
/// gregoriano). Así no depende del calendario del sistema.
public struct FechaCivil: Sendable, Equatable, Hashable, Comparable {
    public let anio: Int
    public let mes: Int
    public let dia: Int

    public init(anio: Int, mes: Int, dia: Int) {
        self.anio = anio
        self.mes = mes
        self.dia = dia
    }

    /// Días desde 1970-01-01 (algoritmo `days_from_civil` de H. Hinnant).
    public var diasDesdeEpoca: Int {
        let y = mes <= 2 ? anio - 1 : anio
        let era = (y >= 0 ? y : y - 399) / 400
        let yoe = y - era * 400
        let mp = (mes + 9) % 12
        let doy = (153 * mp + 2) / 5 + dia - 1
        let doe = yoe * 365 + yoe / 4 - yoe / 100 + doy
        return era * 146097 + doe - 719468
    }

    public init(diasDesdeEpoca z0: Int) {
        let z = z0 + 719468
        let era = (z >= 0 ? z : z - 146096) / 146097
        let doe = z - era * 146097
        let yoe = (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
        let doy = doe - (365 * yoe + yoe / 4 - yoe / 100)
        let mp = (5 * doy + 2) / 153
        let d = doy - (153 * mp + 2) / 5 + 1
        let m = mp < 10 ? mp + 3 : mp - 9
        self.init(anio: yoe + era * 400 + (m <= 2 ? 1 : 0), mes: m, dia: d)
    }

    /// 1 lunes … 7 domingo, como `DateTime.weekday` de Dart.
    public var diaSemana: Int {
        let d = diasDesdeEpoca
        // 1970-01-01 fue jueves (4).
        return ((d % 7) + 7 + 3) % 7 + 1
    }

    public func sumando(dias n: Int) -> FechaCivil {
        FechaCivil(diasDesdeEpoca: diasDesdeEpoca + n)
    }

    /// `yyyyMMdd`.
    public var compacta: String { Relleno.n(anio, 4) + Relleno.n(mes, 2) + Relleno.n(dia, 2) }

    /// `yyyy-MM-dd`.
    public var conGuiones: String { Relleno.n(anio, 4) + "-" + Relleno.n(mes, 2) + "-" + Relleno.n(dia, 2) }

    public static func < (a: FechaCivil, b: FechaCivil) -> Bool { a.diasDesdeEpoca < b.diasDesdeEpoca }
}

enum Relleno {
    static func n(_ v: Int, _ ancho: Int) -> String {
        let s = String(v)
        return String(repeating: "0", count: max(0, ancho - s.count)) + s
    }
}

/// Conversión entre hora de pared de una zona IANA e instantes UTC (ms), con
/// las mismas reglas que `horaLocalAUtc` y `fechaLocalDe` de
/// `safety_core/lib/src/zonas.dart`:
/// - Hora inexistente (salto de primavera): primer instante tras el salto.
/// - Hora repetida (otoño): la primera vez.
///
/// Usa la base de zonas del sistema (`TimeZone`); Dart usa la del paquete
/// `timezone`. Para las reglas actuales coinciden (lo comprueban los
/// vectores).
public enum Zonas {
    static let diaMs: Int64 = 24 * 3600 * 1000

    /// La zona, o UTC si el nombre no existe.
    public static func zona(_ nombre: String) -> TimeZone {
        TimeZone(identifier: nombre) ?? TimeZone(identifier: "UTC")!
    }

    /// Desfase en ms de `zona` en el instante `ms`.
    public static func desfase(_ zona: TimeZone, _ ms: Int64) -> Int64 {
        Int64(zona.secondsFromGMT(for: Date(timeIntervalSince1970: Double(ms) / 1000))) * 1000
    }

    public static func horaLocalAUtc(
        _ nombreZona: String, _ anio: Int, _ mes: Int, _ dia: Int, _ hora: Int, _ minuto: Int
    ) -> Int64 {
        let z = zona(nombreZona)
        let pared = Int64(FechaCivil(anio: anio, mes: mes, dia: dia).diasDesdeEpoca) * diaMs
            + Int64(hora) * 3_600_000 + Int64(minuto) * 60_000
        let o1 = desfase(z, pared - diaMs)
        let o2 = desfase(z, pared + diaMs)
        var validos = [Int64]()
        for o in (o1 == o2 ? [o1] : [o1, o2]) {
            let u = pared - o
            if desfase(z, u) == o { validos.append(u) }
        }
        if let primero = validos.min() { return primero }
        var lo = min(pared - o1, pared - o2)
        var hi = max(pared - o1, pared - o2)
        let antes = desfase(z, lo)
        while hi - lo > 1000 {
            let medio = lo + ((hi - lo) / 2000) * 1000
            if medio == lo { break }
            if desfase(z, medio) == antes { lo = medio } else { hi = medio }
        }
        return hi
    }

    /// Fecha local de `ms` (UTC) en la zona.
    public static func fechaLocal(_ nombreZona: String, _ ms: Int64) -> FechaCivil {
        let local = ms + desfase(zona(nombreZona), ms)
        return FechaCivil(diasDesdeEpoca: Int(divSuelo(local, diaMs)))
    }

    /// Hora y minuto locales de `ms`.
    public static func horaLocal(_ nombreZona: String, _ ms: Int64) -> (hora: Int, minuto: Int) {
        let local = ms + desfase(zona(nombreZona), ms)
        let resto = local - divSuelo(local, diaMs) * diaMs
        return (Int(resto / 3_600_000), Int((resto % 3_600_000) / 60_000))
    }

    static func divSuelo(_ a: Int64, _ b: Int64) -> Int64 {
        let q = a / b
        return (a % b != 0 && (a < 0) != (b < 0)) ? q - 1 : q
    }
}
