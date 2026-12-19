import Foundation

// Tomas previstas y rondas del control por horas, con las mismas reglas e
// ids que `proximas_tomas.dart` y `rondas.dart` de safety_core. Los vectores
// (`horarios.json`) los genera el código Dart real.

/// Una toma prevista (`TomaPrevista` en Dart).
public struct TomaPrevista: Sendable, Equatable, Codable {
    /// `<pautaId>_<yyyyMMdd>_<HHmm>` en hora local de la pauta.
    public let id: String
    public let pautaId: String
    public let pautaVersionId: String
    public let medicamentoId: String
    /// ms UTC.
    public let previstaPara: Int64
    /// `yyyy-MM-dd` local.
    public let fechaLocal: String
    /// `HH:mm` local.
    public let horaLocal: String
}

public enum Horario {
    /// Tomas en `[desde, hasta)` (ms UTC) de `versiones`, ordenadas por
    /// instante y, a igualdad, por id. Una versión aporta tomas si está activa
    /// y entre su `vigenteDesde` y el de la versión siguiente de su pauta.
    public static func proximasTomas(versiones: [FichaPauta], desde: Int64, hasta: Int64) -> [TomaPrevista] {
        guard desde < hasta else { return [] }
        var porPauta = [String: [FichaPauta]]()
        for v in versiones { porPauta[v.pautaId, default: []].append(v) }
        var resultado = [String: TomaPrevista]()
        for (_, lista0) in porPauta {
            let lista = lista0.sorted {
                $0.version != $1.version ? $0.version < $1.version : $0.vigenteDesde < $1.vigenteDesde
            }
            for (i, v) in lista.enumerated() where v.activa {
                let fin: Int64? = i + 1 < lista.count ? lista[i + 1].vigenteDesde : nil
                let primero = Zonas.fechaLocal(v.zonaHoraria, desde - Zonas.diaMs)
                let ultimo = Zonas.fechaLocal(v.zonaHoraria, hasta + Zonas.diaMs)
                var dia = primero
                while dia <= ultimo {
                    if v.incluye(diaSemana: dia.diaSemana) {
                        for hora in v.horas {
                            guard let hm = partirHora(hora) else { continue }
                            let hh = hm.0
                            let mm = hm.1
                            let previsto = Zonas.horaLocalAUtc(v.zonaHoraria, dia.anio, dia.mes, dia.dia, hh, mm)
                            if previsto < desde || previsto >= hasta { continue }
                            if previsto < v.vigenteDesde { continue }
                            if let f = fin, previsto >= f { continue }
                            let hhmm = Relleno.n(hh, 2) + Relleno.n(mm, 2)
                            let id = v.pautaId + "_" + dia.compacta + "_" + hhmm
                            resultado[id] = TomaPrevista(
                                id: id,
                                pautaId: v.pautaId,
                                pautaVersionId: v.id,
                                medicamentoId: v.medicamentoId,
                                previstaPara: previsto,
                                fechaLocal: dia.conGuiones,
                                horaLocal: Relleno.n(hh, 2) + ":" + Relleno.n(mm, 2)
                            )
                        }
                    }
                    dia = dia.sumando(dias: 1)
                }
            }
        }
        return resultado.values.sorted {
            $0.previstaPara != $1.previstaPara ? $0.previstaPara < $1.previstaPara : $0.id < $1.id
        }
    }

    /// "09:05" → (9, 5). Nulo si no es `H:mm` o `HH:mm` válido.
    static func partirHora(_ h: String) -> (Int, Int)? {
        let partes = h.split(separator: ":", omittingEmptySubsequences: false)
        guard partes.count == 2, let hh = Int(partes[0]), let mm = Int(partes[1]),
            (0...23).contains(hh), (0...59).contains(mm)
        else { return nil }
        return (hh, mm)
    }
}

// MARK: - Control por horas

/// Ajustes del control por horas (`AjustesControl` en Dart y ficha
/// `ajustes_control`).
public struct AjustesControl: Sendable, Equatable, Codable {
    public static let horaMinima = 6
    public static let horaMaxima = 23
    public static let ritmos = [1, 2, 3]
    /// De 9 a 21 cada hora (decisión del promotor, 12/10/2026).
    public static let porDefecto = AjustesControl()

    public var activado: Bool
    public var desde: Int
    public var hasta: Int
    public var cadaHoras: Int
    /// ms UTC; nulo, desde siempre.
    public var activoDesde: Int64?
    /// ms UTC del último cambio (gana el más reciente). 0 en los de serie.
    public var modificadoEn: Int64

    public init(
        activado: Bool = true, desde: Int = 9, hasta: Int = 21, cadaHoras: Int = 1,
        activoDesde: Int64? = nil, modificadoEn: Int64 = 0
    ) {
        self.activado = activado
        self.desde = desde
        self.hasta = hasta
        self.cadaHoras = cadaHoras
        self.activoDesde = activoDesde
        self.modificadoEn = modificadoEn
    }

    /// De la fila de la ficha (`FilasFicha.ajustesControl`); nulo si falta
    /// algo o los valores no valen.
    public init?(fila f: ValorJSON) {
        guard
            let activado = f["activado"]?.comoBooleano,
            let desde = f["desde_hora"]?.comoEntero,
            let hasta = f["hasta_hora"]?.comoEntero,
            let cada = f["cada_horas"]?.comoEntero,
            let modificado = f["modificado_en"]?.comoEntero
        else { return nil }
        self.init(
            activado: activado, desde: Int(desde), hasta: Int(hasta), cadaHoras: Int(cada),
            activoDesde: f["activo_desde"]?.comoEntero, modificadoEn: modificado
        )
        guard valido else { return nil }
    }

    public var valido: Bool {
        desde >= Self.horaMinima && hasta <= Self.horaMaxima && desde < hasta && Self.ritmos.contains(cadaHoras)
    }

    public var horas: [Int] {
        guard valido else { return [] }
        return Array(stride(from: desde, through: hasta, by: cadaHoras))
    }
}

/// Una ronda (`RondaControl` en Dart).
public struct RondaControl: Sendable, Equatable, Codable {
    /// `ronda_<yyyyMMdd>_<HH>00`.
    public let id: String
    public let fechaLocal: String
    public let horaLocal: String
    /// ms UTC de la hora en punto.
    public let enPunto: Int64
    /// ms UTC a la que se lanza (con los retrasos).
    public let hora: Int64
}

public enum Rondas {
    public static let prefijo = "ronda_"
    /// ±15 min de una toma retrasan la ronda.
    public static let margenToma: Int64 = 15 * 60_000
    public static let retraso: Int64 = 15 * 60_000
    public static let maxRetrasos = 4
    /// A los 10 min sin respuesta, "sin respuesta".
    public static let esperaRespuesta: Int64 = 10 * 60_000

    public static func esIdRonda(_ id: String) -> Bool { id.hasPrefix(prefijo) }

    public static func idRonda(_ fecha: FechaCivil, hora: Int) -> String {
        prefijo + fecha.compacta + "_" + Relleno.n(hora, 2) + "00"
    }

    /// Como `horaConRetraso`.
    public static func horaConRetraso(_ enPunto: Int64, tomas: [Int64]) -> Int64 {
        var hora = enPunto
        for _ in 0..<maxRetrasos {
            let cerca = tomas.contains { abs($0 - hora) < margenToma }
            if !cerca { break }
            hora += retraso
        }
        return hora
    }

    /// Como `rondasControl`: rondas que se lanzan en `[desde, hasta)`.
    public static func rondas(
        ajustes: AjustesControl, zona: String, desde: Int64, hasta: Int64, tomas: [Int64] = []
    ) -> [RondaControl] {
        guard ajustes.activado, ajustes.valido, hasta > desde else { return [] }
        let primero = Zonas.fechaLocal(zona, desde)
        let ultimo = Zonas.fechaLocal(zona, hasta)
        var r = [RondaControl]()
        var d = primero
        while d <= ultimo {
            let fin = Zonas.horaLocalAUtc(zona, d.anio, d.mes, d.dia, ajustes.hasta, 0)
            for h in ajustes.horas {
                let enPunto = Zonas.horaLocalAUtc(zona, d.anio, d.mes, d.dia, h, 0)
                let hora = horaConRetraso(enPunto, tomas: tomas)
                if hora > fin { continue }
                if let a = ajustes.activoDesde, hora < a { continue }
                if hora < desde || hora >= hasta { continue }
                r.append(
                    RondaControl(
                        id: idRonda(d, hora: h),
                        fechaLocal: d.conGuiones,
                        horaLocal: Relleno.n(h, 2) + ":00",
                        enPunto: enPunto,
                        hora: hora
                    )
                )
            }
            d = d.sumando(dias: 1)
        }
        // Orden estable por hora, como `List.sort` de Dart con la misma
        // clave (las horas no se repiten en la práctica).
        return r.enumerated().sorted {
            $0.element.hora != $1.element.hora ? $0.element.hora < $1.element.hora : $0.offset < $1.offset
        }.map(\.element)
    }
}
