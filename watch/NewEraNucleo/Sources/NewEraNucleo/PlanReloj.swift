import Foundation

// Lo que el reloj programa y enseña, sin pantallas: las notificaciones
// locales de las próximas 48 h, la próxima pastilla y el árbol de preguntas
// de dos botones.

/// Una notificación local programada en el reloj.
public struct NotificacionPlaneada: Sendable, Equatable, Codable {
    public enum Tipo: String, Sendable, Codable {
        case toma
        case ronda
    }

    /// `<sujeto>#<repeticion>`: estable, para sustituir y cancelar.
    public let id: String
    public let tipo: Tipo
    /// Id de la toma o de la ronda.
    public let sujeto: String
    /// ms UTC.
    public let fecha: Int64
    /// 0 la primera; 1, 2… las repeticiones.
    public let repeticion: Int
}

public enum PlanNotificaciones {
    /// Ventana que se programa.
    public static let horizonte: Int64 = 48 * 3_600_000
    /// Repeticiones de una toma: al minuto 0, 2 y 5 (plan 2.2: a los 2 se
    /// repite la voz; a los 5 ya se avisa a la familia).
    public static let repeticionesToma: [Int64] = [0, 2, 5]
    /// Una ronda suena al minuto 0 y se repite a los 2 (plan 2.4 bis).
    public static let repeticionesRonda: [Int64] = [0, 2]
    /// Tope de pendientes que dejamos (el sistema admite 64 por app en iOS;
    /// en watchOS: SIN VERIFICAR). Se guardan 4 huecos para otras.
    public static let tope = 60

    /// Notificaciones futuras (después de `ahora`) de `tomas` y `rondas` que
    /// no están hechas, las más próximas primero, como mucho `tope`.
    public static func calcular(
        tomas: [TomaPrevista],
        rondas: [RondaControl],
        hechas: Set<String>,
        respondidas: Set<String>,
        ahora: Int64
    ) -> [NotificacionPlaneada] {
        var r = [NotificacionPlaneada]()
        let fin = ahora + horizonte
        for t in tomas where !hechas.contains(t.id) {
            for (i, m) in repeticionesToma.enumerated() {
                let f = t.previstaPara + m * 60_000
                if f > ahora && f < fin {
                    r.append(.init(id: "\(t.id)#\(i)", tipo: .toma, sujeto: t.id, fecha: f, repeticion: i))
                }
            }
        }
        for x in rondas where !respondidas.contains(x.id) {
            for (i, m) in repeticionesRonda.enumerated() {
                let f = x.hora + m * 60_000
                if f > ahora && f < fin {
                    r.append(.init(id: "\(x.id)#\(i)", tipo: .ronda, sujeto: x.id, fecha: f, repeticion: i))
                }
            }
        }
        r.sort { $0.fecha != $1.fecha ? $0.fecha < $1.fecha : $0.id < $1.id }
        return Array(r.prefix(tope))
    }

    /// Sujeto de una notificación a partir de su id (`<sujeto>#<n>`).
    public static func sujeto(deId id: String) -> String {
        guard let i = id.lastIndex(of: "#") else { return id }
        return String(id[..<i])
    }
}

public enum Agenda {
    /// Una toma sigue "en curso" (se enseña la pantalla de toma) desde su
    /// hora hasta 30 min después, si no está hecha.
    public static let duracionToma: Int64 = 30 * 60_000

    /// La toma que toca ahora, si hay.
    public static func tomaEnCurso(_ tomas: [TomaPrevista], hechas: Set<String>, ahora: Int64) -> TomaPrevista? {
        tomas.first { !hechas.contains($0.id) && $0.previstaPara <= ahora && ahora - $0.previstaPara <= duracionToma }
    }

    /// La próxima pastilla para la pantalla de inicio: la en curso o la
    /// siguiente sin hacer.
    public static func proxima(_ tomas: [TomaPrevista], hechas: Set<String>, ahora: Int64) -> TomaPrevista? {
        tomaEnCurso(tomas, hechas: hechas, ahora: ahora)
            ?? tomas.first { !hechas.contains($0.id) && $0.previstaPara > ahora }
    }

    /// La ronda que se puede contestar ahora (de su hora a 30 min después) y
    /// que no tiene respuesta.
    public static func rondaAbierta(_ rondas: [RondaControl], respondidas: Set<String>, ahora: Int64) -> RondaControl? {
        rondas.first { !respondidas.contains($0.id) && $0.hora <= ahora && ahora - $0.hora <= duracionToma }
    }
}

// MARK: - Preguntas

/// Las tres preguntas de la ronda en pantallas de dos botones como mucho.
/// Las hojas son las mismas respuestas que la app del iPhone
/// (`pregunta_pantalla.dart`); los nodos intermedios solo reparten.
public indirect enum NodoPregunta: Sendable, Equatable {
    /// Respuesta final (`clave` va en `pregunta_respondida.respuesta`).
    case respuesta(clave: String, texto: String, color: ColorBoton)
    /// Botón que abre otra pantalla con dos botones.
    case mas(texto: String, color: ColorBoton, a: NodoPregunta, b: NodoPregunta)

    public var texto: String {
        switch self {
        case .respuesta(_, let t, _), .mas(let t, _, _, _): return t
        }
    }

    public var color: ColorBoton {
        switch self {
        case .respuesta(_, _, let c), .mas(_, let c, _, _): return c
        }
    }

    /// Todas las claves que salen de este nodo.
    public var claves: [String] {
        switch self {
        case .respuesta(let k, _, _): return [k]
        case .mas(_, _, let a, let b): return a.claves + b.claves
        }
    }
}

public enum ColorBoton: String, Sendable, Equatable {
    case verde, naranja, rojo, azul
}

public struct PreguntaReloj: Sendable, Equatable {
    /// `estado`, `dolor` o `plan`.
    public let tipo: String
    /// Uso de la frase grabada que la dice.
    public let uso: String
    public let texto: String
    public let a: NodoPregunta
    public let b: NodoPregunta

    public static let todas: [PreguntaReloj] = [
        PreguntaReloj(
            tipo: "estado", uso: "como_estas", texto: "¿Cómo estás?",
            a: .respuesta(clave: "bien", texto: "Bien", color: .verde),
            b: .mas(
                texto: "No muy bien", color: .naranja,
                a: .respuesta(clave: "regular", texto: "Regular", color: .naranja),
                b: .respuesta(clave: "mal", texto: "Mal", color: .rojo)
            )
        ),
        PreguntaReloj(
            tipo: "dolor", uso: "te_duele", texto: "¿Te duele algo?",
            a: .respuesta(clave: "nada", texto: "Nada", color: .verde),
            b: .mas(
                texto: "Sí, me duele", color: .naranja,
                a: .respuesta(clave: "poco", texto: "Un poco", color: .naranja),
                b: .respuesta(clave: "mucho", texto: "Mucho", color: .rojo)
            )
        ),
        PreguntaReloj(
            tipo: "plan", uso: "que_haras", texto: "¿Qué vas a hacer luego?",
            a: .respuesta(clave: "pasear", texto: "Pasear", color: .azul),
            b: .mas(
                texto: "Otra cosa", color: .azul,
                a: .respuesta(clave: "descansar", texto: "Descansar", color: .azul),
                b: .mas(
                    texto: "Otra cosa", color: .azul,
                    a: .respuesta(clave: "tele", texto: "Ver la tele", color: .azul),
                    b: .respuesta(clave: "otra", texto: "Otra cosa", color: .azul)
                )
            )
        ),
    ]
}
