import Foundation

/// Lo que el iPhone de la persona manda al reloj por WatchConnectivity
/// (canal `newera/reloj` de la app Flutter, `RelojCanal.swift`). Todo viaja
/// como texto. La clave del círculo se guarda en el llavero del reloj, nunca
/// en `UserDefaults`.
public struct DatosEmparejamiento: Sendable, Equatable, Codable {
    public static let formato = "1"

    public let claveHex: String
    public let versionClave: Int
    public let circuloId: String
    public let personaId: String
    public let url: String
    public let claveAnonima: String
    /// `dispositivo` de los eventos del iPhone (señales de vida).
    public let dispositivoIphone: String?
    /// Zona IANA de la persona (`ContextoApp.zonaHoraria`).
    public let zonaHoraria: String?

    public init(
        claveHex: String, versionClave: Int, circuloId: String, personaId: String,
        url: String, claveAnonima: String, dispositivoIphone: String?, zonaHoraria: String?
    ) {
        self.claveHex = claveHex
        self.versionClave = versionClave
        self.circuloId = circuloId
        self.personaId = personaId
        self.url = url
        self.claveAnonima = claveAnonima
        self.dispositivoIphone = dispositivoIphone
        self.zonaHoraria = zonaHoraria
    }

    /// Del diccionario de WatchConnectivity (claves de `RelojCanal.swift` y
    /// de `enlace_reloj.dart`). Nulo si falta algo o no vale (clave que no
    /// son 64 hex, URL que no es `https://host`).
    public init?(diccionario d: [String: String]) {
        guard
            d["f"] == Self.formato,
            let clave = d["clave"], (try? LlavesCirculo(claveHex: clave)) != nil,
            let circulo = d["circuloId"], !circulo.isEmpty,
            let persona = d["personaId"], !persona.isEmpty,
            let url = d["url"], let anon = d["claveAnon"],
            ConfigCartero(url: url, claveAnonima: anon) != nil
        else { return nil }
        self.init(
            claveHex: clave.lowercased(),
            versionClave: Int(d["versionClave"] ?? "1") ?? 1,
            circuloId: circulo,
            personaId: persona,
            url: url,
            claveAnonima: anon,
            dispositivoIphone: d["dispositivo"].flatMap { $0.isEmpty ? nil : $0 },
            zonaHoraria: d["zona"].flatMap { TimeZone(identifier: $0) == nil ? nil : $0 }
        )
    }

    public var config: ConfigCartero? { ConfigCartero(url: url, claveAnonima: claveAnonima) }
    public func llaves() throws -> LlavesCirculo { try LlavesCirculo(claveHex: claveHex, version: versionClave) }
}

/// Eventos que escribe el reloj, con el mismo formato que la app del iPhone
/// (autor: la persona; dispositivo: el id propio del reloj).
public struct FabricaEventos: Sendable {
    public let circuloId: String
    public let personaId: String
    public let dispositivo: String
    var ulids = GeneradorUlid()

    public init(circuloId: String, personaId: String, dispositivo: String) {
        self.circuloId = circuloId
        self.personaId = personaId
        self.dispositivo = dispositivo
    }

    public mutating func evento(_ tipo: TipoEvento, sujeto: String?, payload: ValorJSON, ahora: Int64) -> Evento {
        Evento(
            ulid: ulids.generar(ahoraMs: ahora),
            circuloId: circuloId,
            autor: personaId,
            dispositivo: dispositivo,
            tipo: tipo,
            sujeto: sujeto,
            ocurridoEn: ahora,
            registradoEn: ahora,
            payload: payload
        )
    }

    public mutating func tomaConfirmada(_ idToma: String, ahora: Int64) -> Evento {
        evento(.tomaConfirmada, sujeto: idToma, payload: TomaConfirmada(origen: "reloj").payload, ahora: ahora)
    }

    public mutating func preguntaRespondida(_ r: PreguntaRespondida, ahora: Int64) -> Evento {
        evento(.preguntaRespondida, sujeto: r.ronda, payload: r.payload, ahora: ahora)
    }

    public mutating func ayudaPedida(ahora: Int64) -> Evento {
        evento(.ayudaPedida, sujeto: nil, payload: AyudaPedida().payload, ahora: ahora)
    }

    public mutating func ubicacion(_ u: UbicacionRegistrada, ahora: Int64) -> Evento {
        evento(.ubicacionRegistrada, sujeto: personaId, payload: u.payload, ahora: ahora)
    }

    public mutating func avisoEnviado(_ a: AvisoPendiente, miembroId: String, resultado: ResultadoAviso, ahora: Int64) -> Evento {
        let p = AvisoEnviado(tipo: a.motivo.rawValue, miembroId: miembroId, resultado: resultado, escalon: a.escalon)
        return evento(.avisoEnviado, sujeto: a.sujeto, payload: p.payload, ahora: ahora)
    }

    /// Un ulid suelto (sujetos de avisos que no tienen evento, como la
    /// batería).
    public mutating func ulid(ahora: Int64) -> String { ulids.generar(ahoraMs: ahora) }
}

/// Recepción y envío con el cartero para el reloj.
public struct SincronizadorReloj: Sendable {
    public let cliente: ClienteCartero
    public let llaves: LlavesCirculo
    public let materializador: MaterializadorReloj
    public let remitente: String
    /// Páginas como mucho por pasada (100 sobres cada una).
    public let maxPaginas: Int

    public init(datos: DatosEmparejamiento, remitente: String, sesion: URLSession = .shared, maxPaginas: Int = 50) throws {
        guard let config = datos.config else { throw ErrorCartero.respuestaNoValida }
        let llaves = try datos.llaves()
        self.llaves = llaves
        self.cliente = try ClienteCartero(config: config, llaves: llaves, sesion: sesion)
        self.materializador = MaterializadorReloj(circuloId: datos.circuloId, dispositivoIphone: datos.dispositivoIphone)
        self.remitente = remitente
        self.maxPaginas = maxPaginas
    }

    /// Lee los sobres nuevos y los aplica a `estado`. Devuelve los cambios de
    /// archivos y si quedó al día (no hay más páginas).
    public func recibir(_ estado: inout EstadoReloj) async throws -> (cambios: CambiosArchivos, alDia: Bool) {
        var cambios = CambiosArchivos()
        for _ in 0..<maxPaginas {
            let pagina = try await cliente.leer(despuesDe: estado.cursor)
            for s in pagina.sobres {
                if let e = Sobres.abrir(s, llaves: llaves, circuloId: materializador.circuloId) {
                    cambios.juntar(materializador.aplicar(e, a: &estado))
                }
            }
            estado.cursor = max(estado.cursor, pagina.ultimo)
            if pagina.filas < cliente.tamLote { return (cambios, true) }
        }
        return (cambios, false)
    }

    /// Cifra y deja `eventos`. Devuelve los ulid aceptados.
    public func enviar(_ eventos: [Evento]) async -> Set<String> {
        let sobres = eventos.compactMap { try? Sobres.sellar($0, llaves: llaves, remitente: remitente) }
        if sobres.isEmpty { return [] }
        return Set(await cliente.dejar(sobres).aceptados)
    }
}
