import Foundation

// Lo que el reloj guarda de los sobres del círculo: solo lo que necesita
// (plan v3, 2.3). Es una réplica reducida de `MaterializadorFichas`
// (`app/lib/core/sync/fichas.dart`): mismos ids y mismas reglas de quién gana
// cuando una fila cambia, pero en un JSON en el reloj en vez de en SQLite.
// Fotos y audios van aparte, en archivos (`Archivo`).

/// Un valor con la marca del evento que lo trajo, para quedarse con el más
/// nuevo (`ocurridoEn` y, si empatan, ulid; como `_hayFichaMasNueva`).
public struct Versionado<T: Codable & Sendable & Equatable>: Codable, Sendable, Equatable {
    public var valor: T
    public var ocurridoEn: Int64
    public var ulid: String

    func esMasViejo(que e: Evento) -> Bool {
        ocurridoEn != e.ocurridoEn ? ocurridoEn < e.ocurridoEn : ulid < e.ulid
    }
}

public struct MiembroReloj: Codable, Sendable, Equatable {
    public var id: String
    public var nombre: String
    public var orden: Int?
    public var baja: Bool
}

public struct VozReloj: Codable, Sendable, Equatable {
    public var id: String
    public var miembroId: String
    public var creadaEn: Int64
    public var retirada: Bool
}

public struct FraseReloj: Codable, Sendable, Equatable {
    public var id: String
    public var vozId: String
    public var uso: String
    public var aprobada: Bool
    public var creadaEn: Int64
    /// Nombre del archivo del audio (nulo: sin audio).
    public var archivo: String?
}

public struct ConsentimientoReloj: Codable, Sendable, Equatable {
    public var id: String
    public var otorgadoEn: Int64
    public var revocaA: String?
}

public struct RespuestaReloj: Codable, Sendable, Equatable {
    public var ronda: String
    public var tipo: String
    public var respuesta: String
    public var ocurridoEn: Int64
}

/// Un archivo que hay que escribir (fotos, audios).
public struct Archivo: Sendable, Equatable {
    public let nombre: String
    public let datos: Data
}

/// Cambios en archivos que pide aplicar un evento.
public struct CambiosArchivos: Sendable, Equatable {
    public var escribir: [Archivo] = []
    public var borrar: [String] = []

    public init() {}

    mutating func juntar(_ o: CambiosArchivos) {
        escribir += o.escribir
        borrar += o.borrar
    }
}

public struct EstadoReloj: Codable, Sendable, Equatable {
    /// Último `sobres.id` leído.
    public var cursor: Int64 = 0
    public var zonaHoraria: String?
    public var medicamentos: [String: Versionado<FichaMedicamento>] = [:]
    /// Por id de versión.
    public var pautas: [String: FichaPauta] = [:]
    /// Ids de las fotos guardadas (archivo `foto-<id>`).
    public var fotos: Set<String> = []
    public var voces: [String: Versionado<VozReloj>] = [:]
    public var frases: [String: Versionado<FraseReloj>] = [:]
    public var miembros: [String: Versionado<MiembroReloj>] = [:]
    public var ajustes: AjustesControl?
    public var consentimientosUbicacion: [ConsentimientoReloj] = []
    /// Tomas confirmadas o cerradas: id → ms.
    public var hechas: [String: Int64] = [:]
    public var respuestas: [RespuestaReloj] = []
    /// Claves de `aviso_enviado` con resultado `enviado` → ms.
    public var avisosEnviados: [String: Int64] = [:]
    /// Último `registradoEn` de un evento del iPhone de la persona.
    public var ultimaSenalIphone: Int64?
    public var bateria = EstadoBateria()

    public init() {}

    // MARK: Lecturas

    /// Pautas vigentes de medicamentos no retirados.
    public var versionesPauta: [FichaPauta] {
        pautas.values.filter { p in
            guard let m = medicamentos[p.medicamentoId] else { return false }
            return m.valor.retiradoEn == nil
        }
    }

    public func medicamento(deToma t: TomaPrevista) -> FichaMedicamento? {
        medicamentos[t.medicamentoId]?.valor
    }

    public var idsHechas: Set<String> { Set(hechas.keys) }
    public var rondasRespondidas: Set<String> { Set(respuestas.map(\.ronda)) }

    /// Ajustes del control por horas (los de serie si no han llegado).
    public var ajustesControl: AjustesControl { ajustes ?? .porDefecto }

    /// Familiares en el orden de Círculo (puesto, sin puesto al final; luego
    /// nombre), como `EnvioAvisos.familiares`.
    public var familiares: [FamiliarAviso] {
        miembros.values.map(\.valor).filter { !$0.baja }.sorted { a, b in
            switch (a.orden, b.orden) {
            case (nil, .some): return false
            case (.some, nil): return true
            case let (.some(x), .some(y)) where x != y: return x < y
            default: return a.nombre < b.nombre
            }
        }.map { FamiliarAviso(id: $0.id, orden: $0.orden) }
    }

    /// Ubicación encendida (`UbicacionRepositorio.encendidaDesde` no nulo).
    public var ubicacionVigente: Bool {
        let revocados = Set(consentimientosUbicacion.compactMap(\.revocaA))
        return consentimientosUbicacion.contains { $0.revocaA == nil && !revocados.contains($0.id) }
    }

    /// Nivel de la última respuesta de dolor del día local de `ahora`.
    public func dolorAntes(zona: String, ahora: Int64) -> Int {
        let hoy = Zonas.fechaLocal(zona, ahora)
        let delDia = respuestas.filter { $0.tipo == "dolor" && Zonas.fechaLocal(zona, $0.ocurridoEn) == hoy }
        guard let ultima = delDia.max(by: { $0.ocurridoEn < $1.ocurridoEn }) else { return 0 }
        return ReglasAviso.nivelDolor[ultima.respuesta] ?? 0
    }

    /// La frase que suena para `uso` (`elegirFrase` de
    /// `voces_repositorio.dart`): la de `vozPreferida` si está activa y la
    /// tiene aprobada con audio; si no, la de la primera voz activa por el
    /// orden de los familiares y, en cada uno, la más reciente.
    public func frase(uso: String, vozPreferida: String? = nil) -> FraseReloj? {
        let activas = voces.values.map(\.valor).filter { !$0.retirada }
        if activas.isEmpty { return nil }
        var orden = [VozReloj]()
        if let p = activas.first(where: { $0.id == vozPreferida }) { orden.append(p) }
        let todos = miembros.values.map(\.valor).sorted { a, b in
            switch (a.orden, b.orden) {
            case (nil, .some): return false
            case (.some, nil): return true
            case let (.some(x), .some(y)) where x != y: return x < y
            default: return a.nombre < b.nombre
            }
        }
        for m in todos {
            orden += activas.filter { $0.miembroId == m.id && $0.id != vozPreferida }
                .sorted { $0.creadaEn > $1.creadaEn }
        }
        for v in orden {
            let mejor = frases.values.map(\.valor)
                .filter { $0.vozId == v.id && $0.uso == uso && $0.aprobada && $0.archivo != nil }
                .max { $0.creadaEn < $1.creadaEn }
            if let f = mejor { return f }
        }
        return nil
    }

    // MARK: Limpieza

    /// Olvida tomas, respuestas y avisos de hace más de 3 días. Devuelve los
    /// archivos de fotos que ya no usa ningún medicamento.
    public mutating func podar(ahora: Int64) -> [String] {
        let limite = ahora - 3 * 24 * 3_600_000
        hechas = hechas.filter { $0.value >= limite }
        respuestas = respuestas.filter { $0.ocurridoEn >= limite }
        avisosEnviados = avisosEnviados.filter { $0.value >= limite }
        let usadas = Set(medicamentos.values.flatMap { [$0.valor.fotoPastillaId, $0.valor.fotoCajaId] }.compactMap { $0 })
        let sobran = fotos.subtracting(usadas)
        fotos.subtract(sobran)
        return sobran.sorted().map(MaterializadorReloj.archivoFoto)
    }
}

/// Aplica al estado del reloj los eventos que llegan del cartero (y los que
/// hace el propio reloj). Nunca lanza: un evento raro se ignora.
public struct MaterializadorReloj: Sendable {
    public let circuloId: String
    /// `dispositivo` del iPhone de la persona (para las señales de vida).
    public let dispositivoIphone: String?

    public init(circuloId: String, dispositivoIphone: String?) {
        self.circuloId = circuloId
        self.dispositivoIphone = dispositivoIphone
    }

    static func idSeguro(_ s: String) -> Bool {
        let u = Array(s.utf8)
        return (1...64).contains(u.count) && u.allSatisfy {
            (0x30...0x39).contains($0) || (0x41...0x5A).contains($0) || (0x61...0x7A).contains($0) || $0 == 0x2D
        }
    }

    static func extSegura(_ s: String) -> Bool {
        let u = Array(s.utf8)
        return (1...5).contains(u.count) && u.allSatisfy { (0x30...0x39).contains($0) || (0x61...0x7A).contains($0) }
    }

    public static func archivoFoto(_ id: String) -> String { "foto-\(id)" }

    @discardableResult
    public func aplicar(_ e: Evento, a s: inout EstadoReloj) -> CambiosArchivos {
        var cambios = CambiosArchivos()
        if e.circuloId != circuloId { return cambios }
        if let d = dispositivoIphone, e.dispositivo == d {
            s.ultimaSenalIphone = max(s.ultimaSenalIphone ?? 0, e.registradoEn)
        }
        guard let tipo = e.tipoConocido else { return cambios }
        switch tipo {
        case .fichaCreada, .fichaModificada:
            if let f = Ficha(evento: e), let p = e.payloadJSON {
                cambios.juntar(ficha(f, payload: p, evento: e, a: &s))
            }
        case .tomaConfirmada, .tomaCerradaPorFamiliar:
            if let t = e.sujeto { s.hechas[t] = min(s.hechas[t] ?? e.ocurridoEn, e.ocurridoEn) }
        case .preguntaRespondida:
            if let p = e.payloadJSON, let r = PreguntaRespondida(payload: p) {
                let nueva = RespuestaReloj(ronda: r.ronda, tipo: r.tipo, respuesta: r.respuesta, ocurridoEn: e.ocurridoEn)
                if !s.respuestas.contains(nueva) { s.respuestas.append(nueva) }
            }
        case .avisoEnviado:
            if let suj = e.sujeto, let p = e.payloadJSON, let a = AvisoEnviado(payload: p), a.resultado == .enviado {
                let k = ReglasAviso.clave(motivo: a.tipo, sujeto: suj, escalon: a.escalon, miembroId: a.miembroId)
                s.avisosEnviados[k] = e.ocurridoEn
            }
        default:
            break
        }
        return cambios
    }

    func ficha(_ f: Ficha, payload: ValorJSON, evento e: Evento, a s: inout EstadoReloj) -> CambiosArchivos {
        var c = CambiosArchivos()
        let fila = f.fila
        guard let id = fila["id"]?.comoTexto, id == e.sujeto else { return c }
        switch f.tipo {
        case "foto":
            guard Self.idSeguro(id), !s.fotos.contains(id), let foto = FichaFoto(fila: fila) else { return c }
            s.fotos.insert(id)
            c.escribir.append(Archivo(nombre: Self.archivoFoto(id), datos: foto.bytes))
        case "medicamento":
            guard let m = FichaMedicamento(fila: fila) else { return c }
            if let ya = s.medicamentos[id], !ya.esMasViejo(que: e) { return c }
            s.medicamentos[id] = Versionado(valor: m, ocurridoEn: e.ocurridoEn, ulid: e.ulid)
        case "pauta":
            guard let p = FichaPauta(fila: fila), s.pautas[id] == nil else { return c }
            // Otra versión con el mismo número: se queda la que ya estaba.
            if s.pautas.values.contains(where: { $0.pautaId == p.pautaId && $0.version == p.version }) { return c }
            s.pautas[id] = p
        case "persona":
            if let z = fila["zona_horaria"]?.comoTexto, fila["circulo_id"]?.comoTexto == circuloId,
                TimeZone(identifier: z) != nil
            {
                s.zonaHoraria = z
            }
        case "miembro":
            guard fila["circulo_id"]?.comoTexto == circuloId, let nombre = fila["nombre"]?.comoTexto else { return c }
            if let ya = s.miembros[id], !ya.esMasViejo(que: e) { return c }
            var orden: Int?
            if let o = fila["orden_escalado"]?.comoEntero { orden = Int(o) }
            let baja = !(fila["baja_en"]?.esNulo ?? true)
            s.miembros[id] = Versionado(
                valor: MiembroReloj(id: id, nombre: nombre, orden: orden, baja: baja),
                ocurridoEn: e.ocurridoEn, ulid: e.ulid)
        case "voz":
            guard let miembro = fila["miembro_id"]?.comoTexto, let creada = fila["creada_en"]?.comoEntero else {
                return c
            }
            let retiradaAhora = !(fila["retirada_en"]?.esNulo ?? true)
            let ya = s.voces[id]
            // Retirar no tiene vuelta atrás.
            let retirada = retiradaAhora || (ya?.valor.retirada ?? false)
            if let ya, !ya.esMasViejo(que: e), retirada == ya.valor.retirada { return c }
            s.voces[id] = Versionado(
                valor: VozReloj(id: id, miembroId: miembro, creadaEn: creada, retirada: retirada),
                ocurridoEn: max(e.ocurridoEn, ya?.ocurridoEn ?? 0), ulid: e.ulid)
            if retirada {
                for (fid, fr) in s.frases where fr.valor.vozId == id {
                    if let a = fr.valor.archivo { c.borrar.append(a) }
                    s.frases[fid]?.valor.archivo = nil
                }
            }
        case "frase":
            guard Self.idSeguro(id),
                let vozId = fila["voz_id"]?.comoTexto,
                let uso = fila["uso"]?.comoTexto,
                let aprobada = fila["aprobada"]?.comoBooleano,
                let creada = fila["creada_en"]?.comoEntero
            else { return c }
            if let ya = s.frases[id], !ya.esMasViejo(que: e) { return c }
            var archivo: String?
            let vozActiva = !(s.voces[vozId]?.valor.retirada ?? false)
            if vozActiva, let b64 = payload["audio"]?.comoTexto, let datos = Data(base64Encoded: b64), !datos.isEmpty {
                let pedida = payload["audio_ext"]?.comoTexto ?? "m4a"
                let ext = Self.extSegura(pedida) ? pedida : "m4a"
                let nombre = "frase-\(id)-\(creada).\(ext)"
                c.escribir.append(Archivo(nombre: nombre, datos: datos))
                archivo = nombre
            }
            if let vieja = s.frases[id]?.valor.archivo, vieja != archivo { c.borrar.append(vieja) }
            s.frases[id] = Versionado(
                valor: FraseReloj(id: id, vozId: vozId, uso: uso, aprobada: aprobada, creadaEn: creada, archivo: archivo),
                ocurridoEn: e.ocurridoEn, ulid: e.ulid)
        case "ajustes_control":
            guard id == circuloId, let a = AjustesControl(fila: fila) else { return c }
            if let ya = s.ajustes, a.modificadoEn < ya.modificadoEn { return c }
            s.ajustes = a
        case "consentimiento":
            guard fila["sobre"]?.comoTexto == "ubicacion", fila["circulo_id"]?.comoTexto == circuloId,
                let otorgado = fila["otorgado_en"]?.comoEntero,
                !s.consentimientosUbicacion.contains(where: { $0.id == id })
            else { return c }
            s.consentimientosUbicacion.append(
                ConsentimientoReloj(id: id, otorgadoEn: otorgado, revocaA: fila["revoca_a"]?.comoTexto))
        default:
            break
        }
        return c
    }
}
