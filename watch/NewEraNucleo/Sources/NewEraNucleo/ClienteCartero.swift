import Foundation

#if canImport(FoundationNetworking)
    import FoundationNetworking // Linux; en Apple no hace falta.
#endif

/// Dónde está el cartero (Supabase). URL y clave anon llegan de fuera (en el
/// repositorio están en `supabase/proyecto.json`); nunca van en el código.
/// La clave anon es pública por diseño: lo que manda son las políticas RLS.
public struct ConfigCartero: Sendable, Equatable {
    /// `https://<algo>` sin ruta ni barra final.
    public let url: String
    public let claveAnonima: String

    /// Nula si la URL no es `https://<host>` sin ruta o falta la clave, como
    /// `ConfigSync.valida` en Dart.
    public init?(url: String, claveAnonima: String) {
        var u = url.trimmingCharacters(in: .whitespacesAndNewlines)
        while u.hasSuffix("/") { u.removeLast() }
        let clave = claveAnonima.trimmingCharacters(in: .whitespacesAndNewlines)
        guard
            !clave.isEmpty,
            let c = URLComponents(string: u),
            c.scheme == "https",
            let host = c.host, !host.isEmpty,
            c.path.isEmpty || c.path == "/"
        else { return nil }
        self.url = u
        self.claveAnonima = clave
    }
}

/// Un sobre tal como lo devuelve el servidor (tabla `sobres`).
public struct SobreRecibido: Sendable, Equatable {
    /// `sobres.id`: orden de llegada en el servidor.
    public let posicion: Int64
    public let ulid: String
    public let remitente: String
    public let versionClave: Int
    public let nonce: Data
    public let contenido: Data

    public init(
        posicion: Int64,
        ulid: String,
        remitente: String,
        versionClave: Int,
        nonce: Data,
        contenido: Data
    ) {
        self.posicion = posicion
        self.ulid = ulid
        self.remitente = remitente
        self.versionClave = versionClave
        self.nonce = nonce
        self.contenido = contenido
    }
}

/// Un sobre para dejar en el servidor.
public struct SobreParaDejar: Sendable, Equatable {
    public let ulid: String
    /// Id aleatorio del dispositivo que envía (1 a 64 caracteres).
    public let remitente: String
    public let versionClave: Int
    public let nonce: Data
    public let contenido: Data

    public init(ulid: String, remitente: String, versionClave: Int, nonce: Data, contenido: Data) {
        self.ulid = ulid
        self.remitente = remitente
        self.versionClave = versionClave
        self.nonce = nonce
        self.contenido = contenido
    }
}

/// Una página de sobres: los legibles, el último `id` visto (aunque su fila
/// no se pudiera leer) y cuántas filas vinieron (si son `limite`, hay más).
public struct PaginaSobres: Sendable, Equatable {
    public let sobres: [SobreRecibido]
    public let ultimo: Int64
    public let filas: Int
}

/// Cómo acabó un envío: aceptados (están en el servidor, también si ya
/// estaban de antes) y rechazados (reintentar más tarde).
public struct ResultadoEnvio: Sendable, Equatable {
    public let aceptados: [String]
    public let rechazados: [String]
}

public enum ErrorCartero: Error, Sendable, Equatable {
    /// El token no son 64 hex en minúsculas.
    case tokenNoValido
    /// El servidor respondió con este código HTTP.
    case http(Int)
    /// La respuesta no es la esperada.
    case respuestaNoValida
}

/// Cliente REST (PostgREST) del cartero, con las mismas peticiones que
/// `SupabaseTransport` en `app/lib/core/sync/supabase_transport.dart` (que
/// usa el paquete `supabase` de Dart). Los vectores guardan las peticiones
/// exactas de Dart y las pruebas comparan.
///
/// Cabeceras de todas: `apikey: <anon>`, `Authorization: Bearer <anon>` (sin
/// cuentas de usuario) y `x-circulo-token: <token>`, que leen las políticas
/// RLS de `supabase/schema.sql`.
// SIN VERIFICAR: que `URLSession` sea `Sendable` en los SDK de Xcode 26 (lo
// es desde hace años como `@unchecked Sendable`; si no, la CI lo dirá).
public struct ClienteCartero: Sendable {
    public static let tabla = "sobres"
    public static let cabeceraToken = "x-circulo-token"
    public static let columnasLectura = "id,ulid,remitente,version_clave,nonce,contenido"
    static let columnasEscritura = ["ulid", "circulo_token", "remitente", "version_clave", "nonce", "contenido"]

    public let config: ConfigCartero
    public let token: String
    let sesion: URLSession
    /// Tiempo máximo de cada petición (20 s, como `requestTimeout` en Dart).
    public let tiempoMaximo: TimeInterval
    /// Filas por página y sobres por envío (100, como `tamLote` en Dart).
    public let tamLote: Int

    public init(
        config: ConfigCartero,
        token: String,
        sesion: URLSession = .shared,
        tiempoMaximo: TimeInterval = 20,
        tamLote: Int = 100
    ) throws {
        let u = Array(token.utf8)
        guard u.count == 64, u.allSatisfy({ (0x30...0x39).contains($0) || (0x61...0x66).contains($0) }) else {
            throw ErrorCartero.tokenNoValido
        }
        self.config = config
        self.token = token
        self.sesion = sesion
        self.tiempoMaximo = tiempoMaximo
        self.tamLote = max(1, tamLote)
    }

    /// Con las llaves del círculo (usa su token).
    public init(
        config: ConfigCartero,
        llaves: LlavesCirculo,
        sesion: URLSession = .shared,
        tiempoMaximo: TimeInterval = 20,
        tamLote: Int = 100
    ) throws {
        try self.init(
            config: config,
            token: llaves.token,
            sesion: sesion,
            tiempoMaximo: tiempoMaximo,
            tamLote: tamLote
        )
    }

    // MARK: Leer

    /// Sobres del círculo con `id > despuesDe`, en orden, hasta `tamLote`.
    /// `GET /rest/v1/sobres?select=…&circulo_token=eq.<token>&id=gt.<n>&order=id.asc.nullslast&limit=<n>`
    public func leer(despuesDe desde: Int64) async throws -> PaginaSobres {
        let r = try peticion(
            metodo: "GET",
            consulta: [
                URLQueryItem(name: "select", value: Self.columnasLectura),
                URLQueryItem(name: "circulo_token", value: "eq.\(token)"),
                URLQueryItem(name: "id", value: "gt.\(desde)"),
                URLQueryItem(name: "order", value: "id.asc.nullslast"),
                URLQueryItem(name: "limit", value: String(tamLote)),
            ],
            cuerpo: nil
        )
        let datos = try await ejecutar(r)
        guard let filas = (try? ValorJSON.analizar(datos))?.comoLista else {
            throw ErrorCartero.respuestaNoValida
        }
        var sobres = [SobreRecibido]()
        var ultimo = desde
        for f in filas {
            guard let id = f["id"]?.comoEntero else { continue }
            if id > ultimo { ultimo = id }
            // Fila ilegible: se salta (descifrarla tampoco sería posible).
            guard
                let ulid = f["ulid"]?.comoTexto,
                let version = f["version_clave"]?.comoEntero,
                let n = f["nonce"]?.comoTexto, let nonce = Data(base64Encoded: n),
                let c = f["contenido"]?.comoTexto, let contenido = Data(base64Encoded: c)
            else { continue }
            sobres.append(
                SobreRecibido(
                    posicion: id,
                    ulid: ulid,
                    remitente: f["remitente"]?.comoTexto ?? "",
                    versionClave: Int(version),
                    nonce: nonce,
                    contenido: contenido
                )
            )
        }
        return PaginaSobres(sobres: sobres, ultimo: ultimo, filas: filas.count)
    }

    // MARK: Dejar

    /// Deja los sobres en lotes de `tamLote` ignorando los ulid repetidos
    /// (`INSERT … ON CONFLICT (ulid) DO NOTHING`) y luego pregunta cuáles
    /// están ya en el servidor para este círculo: esos son los aceptados,
    /// aunque estuvieran de un envío anterior. Como en Dart: si el servidor
    /// rechaza un lote entero (4xx), se prueba de uno en uno; sin red, el lote
    /// queda rechazado. Nunca lanza.
    public func dejar(_ sobres: [SobreParaDejar]) async -> ResultadoEnvio {
        var aceptados = [String]()
        var rechazados = [String]()
        var i = 0
        while i < sobres.count {
            let lote = Array(sobres[i..<min(i + tamLote, sobres.count)])
            i += tamLote
            let ulids = lote.map(\.ulid)
            do {
                let enServidor = try await dejarLote(lote)
                for u in ulids {
                    if enServidor.contains(u) { aceptados.append(u) } else { rechazados.append(u) }
                }
            } catch {
                rechazados.append(contentsOf: ulids)
            }
        }
        return ResultadoEnvio(aceptados: aceptados, rechazados: rechazados)
    }

    func dejarLote(_ lote: [SobreParaDejar]) async throws -> Set<String> {
        do {
            try await insertar(lote)
        } catch ErrorCartero.http(let codigo) where (400..<500).contains(codigo) {
            // El servidor (no la red) rechazó el lote: de uno en uno, para que
            // los buenos no esperen por uno fuera de formato.
            if lote.count > 1 {
                for s in lote {
                    try? await insertar([s])
                }
            }
        }
        return try await enServidor(lote.map(\.ulid))
    }

    /// `POST /rest/v1/sobres?on_conflict=ulid&columns="ulid",…` con
    /// `Prefer: resolution=ignore-duplicates`, como el `upsert` de
    /// supabase-dart con `ignoreDuplicates: true`.
    func insertar(_ sobres: [SobreParaDejar]) async throws {
        let filas = ValorJSON.lista(sobres.map { (s: SobreParaDejar) -> ValorJSON in
            .objeto([
                ParJSON("ulid", .texto(s.ulid)),
                ParJSON("circulo_token", .texto(token)),
                ParJSON("remitente", .texto(s.remitente)),
                ParJSON("version_clave", .entero(Int64(s.versionClave))),
                ParJSON("nonce", .texto(s.nonce.base64EncodedString())),
                ParJSON("contenido", .texto(s.contenido.base64EncodedString())),
            ])
        })
        let columnas = Self.columnasEscritura.map { "\"\($0)\"" }.joined(separator: ",")
        var r = try peticion(
            metodo: "POST",
            consulta: [
                URLQueryItem(name: "on_conflict", value: "ulid"),
                URLQueryItem(name: "columns", value: columnas),
            ],
            cuerpo: Data(filas.escribir().utf8)
        )
        r.setValue("resolution=ignore-duplicates", forHTTPHeaderField: "Prefer")
        _ = try await ejecutar(r)
    }

    /// Cuáles de `ulids` están en el servidor para este círculo.
    /// `GET /rest/v1/sobres?select=ulid&circulo_token=eq.<token>&ulid=in.("a","b")`
    func enServidor(_ ulids: [String]) async throws -> Set<String> {
        let lista = ulids.map { "\"\($0)\"" }.joined(separator: ",")
        let r = try peticion(
            metodo: "GET",
            consulta: [
                URLQueryItem(name: "select", value: "ulid"),
                URLQueryItem(name: "circulo_token", value: "eq.\(token)"),
                URLQueryItem(name: "ulid", value: "in.(\(lista))"),
            ],
            cuerpo: nil
        )
        let datos = try await ejecutar(r)
        guard let filas = (try? ValorJSON.analizar(datos))?.comoLista else {
            throw ErrorCartero.respuestaNoValida
        }
        return Set(filas.compactMap { $0["ulid"]?.comoTexto })
    }

    // MARK: HTTP

    func peticion(metodo: String, consulta: [URLQueryItem], cuerpo: Data?) throws -> URLRequest {
        guard var c = URLComponents(string: config.url + "/rest/v1/" + Self.tabla) else {
            throw ErrorCartero.respuestaNoValida
        }
        c.queryItems = consulta
        guard let url = c.url else { throw ErrorCartero.respuestaNoValida }
        var r = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: tiempoMaximo)
        r.httpMethod = metodo
        r.setValue(config.claveAnonima, forHTTPHeaderField: "apikey")
        // SIN VERIFICAR: Apple lista `Authorization` entre las cabeceras que
        // URLSession «puede» gestionar por su cuenta; en la práctica respeta
        // la que se pone en la petición (lo hace también supabase-swift).
        r.setValue("Bearer \(config.claveAnonima)", forHTTPHeaderField: "Authorization")
        r.setValue(token, forHTTPHeaderField: Self.cabeceraToken)
        r.setValue("application/json", forHTTPHeaderField: "Accept")
        if metodo == "GET" {
            r.setValue("public", forHTTPHeaderField: "Accept-Profile")
        } else {
            r.setValue("public", forHTTPHeaderField: "Content-Profile")
            r.setValue("application/json", forHTTPHeaderField: "Content-Type")
        }
        r.httpBody = cuerpo
        return r
    }

    func ejecutar(_ r: URLRequest) async throws -> Data {
        let (datos, respuesta) = try await sesion.data(for: r)
        guard let http = respuesta as? HTTPURLResponse else { throw ErrorCartero.respuestaNoValida }
        guard (200..<300).contains(http.statusCode) else { throw ErrorCartero.http(http.statusCode) }
        return datos
    }
}
