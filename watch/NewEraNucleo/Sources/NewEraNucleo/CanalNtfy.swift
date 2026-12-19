import Foundation

#if canImport(FoundationNetworking)
    import FoundationNetworking // Linux; en Apple no hace falta.
#endif

/// Lo que ve el servicio de avisos: siempre lo mismo, sin datos de nadie
/// (`TextoAviso` en `app/lib/core/avisos/canal_avisos.dart`).
public enum TextoAviso {
    public static let cuerpo = "NEW-ERA: hay un aviso. Abre la app."
    public static let titulo = "NEW-ERA"
    /// Una campana, igual en todos.
    public static let etiquetas = "bell"
    /// Al tocar el aviso se abre la app en Hoy.
    public static let enlace = "newera://hoy"
}

/// Cómo acabó un aviso (`ResultadoAviso` en safety_core; va en
/// `aviso_enviado.resultado`).
public enum ResultadoAviso: String, Sendable {
    case enviado
    case fallido
}

/// ntfy.sh, como `CanalNtfy` en Dart: `POST https://ntfy.sh/<tema>` con el
/// cuerpo fijo y las cabeceras `Title`, `Priority` (1 a 5), `Tags` y
/// `Click`. Sin cuenta ni coste.
///
/// - Reintentos con espera creciente si no hay red o el servidor falla (5xx,
///   408).
/// - 429: se espera lo que diga `Retry-After` (tope `esperaMaxima`) o, si no
///   lo dice, de `esperaLimite` en adelante.
/// - Otros 4xx: no se reintenta.
///
/// A diferencia de Dart no hay cola: quien llame debe enviar de uno en uno
/// (la app del reloj envía pocos avisos).
public struct CanalNtfy: Sendable {
    public let nombre = "ntfy"
    public let servidor: String
    let sesion: URLSession
    public let intentos: Int
    public let esperaMinima: Duration
    public let esperaMaxima: Duration
    public let esperaLimite: Duration
    /// Tiempo máximo de cada petición.
    public let tiempoMaximo: TimeInterval
    let esperar: @Sendable (Duration) async -> Void

    public init(
        servidor: String = "https://ntfy.sh",
        sesion: URLSession = .shared,
        intentos: Int = 4,
        esperaMinima: Duration = .seconds(2),
        esperaMaxima: Duration = .seconds(60),
        esperaLimite: Duration = .seconds(5),
        tiempoMaximo: TimeInterval = 15,
        esperar: (@Sendable (Duration) async -> Void)? = nil
    ) {
        self.servidor = servidor
        self.sesion = sesion
        self.intentos = max(1, intentos)
        self.esperaMinima = esperaMinima
        self.esperaMaxima = esperaMaxima
        self.esperaLimite = esperaLimite
        self.tiempoMaximo = tiempoMaximo
        if let esperar {
            self.esperar = esperar
        } else {
            self.esperar = { d in
                _ = try? await Task.sleep(for: d)
            }
        }
    }

    /// Solo letras, números, `_` y `-`, de 1 a 64.
    public static func temaValido(_ tema: String) -> Bool {
        let u = Array(tema.utf8)
        return (1...64).contains(u.count) && u.allSatisfy { c in
            (0x30...0x39).contains(c) || (0x41...0x5A).contains(c) || (0x61...0x7A).contains(c)
                || c == 0x5F || c == 0x2D
        }
    }

    /// La petición del aviso fijo a `tema` con `prioridad` (se ajusta a 1…5).
    public func peticion(tema: String, prioridad: Int) -> URLRequest? {
        guard Self.temaValido(tema), let url = URL(string: servidor + "/" + tema) else { return nil }
        var r = URLRequest(url: url, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: tiempoMaximo)
        r.httpMethod = "POST"
        r.setValue(TextoAviso.titulo, forHTTPHeaderField: "Title")
        r.setValue(String(min(max(prioridad, 1), 5)), forHTTPHeaderField: "Priority")
        r.setValue(TextoAviso.etiquetas, forHTTPHeaderField: "Tags")
        r.setValue(TextoAviso.enlace, forHTTPHeaderField: "Click")
        r.setValue("text/plain; charset=utf-8", forHTTPHeaderField: "Content-Type")
        r.httpBody = Data(TextoAviso.cuerpo.utf8)
        return r
    }

    /// Publica el aviso fijo. Nunca lanza: devuelve cómo acabó.
    public func publicar(tema: String, prioridad: Int) async -> ResultadoAviso {
        guard let r = peticion(tema: tema, prioridad: prioridad) else { return .fallido }
        var n = 1
        while true {
            let espera: Duration
            do {
                let (_, respuesta) = try await sesion.data(for: r)
                guard let http = respuesta as? HTTPURLResponse else { return .fallido }
                let codigo = http.statusCode
                if (200..<300).contains(codigo) { return .enviado }
                if codigo == 429 {
                    let pedida = http.value(forHTTPHeaderField: "Retry-After").flatMap { Int($0) }
                    if let p = pedida, p > 0 {
                        espera = min(.seconds(p), esperaMaxima)
                    } else {
                        espera = Self.esperaCreciente(n, minima: esperaLimite, maxima: esperaMaxima)
                    }
                } else if codigo == 408 || codigo >= 500 {
                    espera = Self.esperaCreciente(n, minima: esperaMinima, maxima: esperaMaxima)
                } else {
                    return .fallido
                }
            } catch {
                // Sin red, sin respuesta a tiempo o conexión cortada.
                espera = Self.esperaCreciente(n, minima: esperaMinima, maxima: esperaMaxima)
            }
            if n >= intentos { return .fallido }
            await esperar(espera)
            n += 1
        }
    }

    /// Como `esperaCreciente` de `reintentos.dart`: `minima · 2^(n-1)` con
    /// tope `maxima` y hasta un 20 % más al azar.
    static func esperaCreciente(_ intento: Int, minima: Duration, maxima: Duration) -> Duration {
        let exp = min(max(intento - 1, 0), 20)
        let minMs = Int64(minima.components.seconds) * 1000 + minima.components.attoseconds / 1_000_000_000_000_000
        let maxMs = Int64(maxima.components.seconds) * 1000 + maxima.components.attoseconds / 1_000_000_000_000_000
        let base = min(minMs * (Int64(1) << Int64(exp)), maxMs)
        let extra = Int64.random(in: 0...(base / 5))
        return .milliseconds(min(base + extra, maxMs))
    }
}
