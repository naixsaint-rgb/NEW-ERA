import Foundation

// Avisos a la familia desde el reloj: los mismos motivos, destinatarios y
// claves que `safety_core/lib/src/avisos.dart` y `EnvioAvisos`, y la regla de
// quién avisa cuando el iPhone y el reloj están vivos a la vez.

/// `MotivoAviso` de safety_core, con su prioridad de ntfy.
public enum MotivoAviso: String, Sendable, CaseIterable, Codable {
    case tomaSinConfirmar = "toma_sin_confirmar"
    case ayudaPedida = "ayuda_pedida"
    case estadoMal = "estado_mal"
    case dolorNuevo = "dolor_nuevo"
    case rondaSinRespuesta = "ronda_sin_respuesta"
    case fueraDeZona = "fuera_de_zona"
    /// Nuevo (19/12/2026): la batería del reloj ha bajado del 15 %.
    case bateriaBaja = "bateria_baja"

    public var prioridad: Int {
        switch self {
        case .tomaSinConfirmar, .ayudaPedida, .estadoMal, .fueraDeZona: return 5
        case .dolorNuevo, .rondaSinRespuesta, .bateriaBaja: return 4
        }
    }
}

/// Un aviso que toca enviar (`AvisoPendiente`).
public struct AvisoPendiente: Sendable, Equatable, Codable {
    public let motivo: MotivoAviso
    /// Toma, ronda o ulid del evento que lo causó.
    public let sujeto: String
    /// ms UTC desde cuándo toca.
    public let vence: Int64
    /// 1 o 2 en las tomas; 0 en los inmediatos (a todos).
    public let escalon: Int

    public init(motivo: MotivoAviso, sujeto: String, vence: Int64, escalon: Int = 0) {
        self.motivo = motivo
        self.sujeto = sujeto
        self.vence = vence
        self.escalon = escalon
    }
}

/// Un familiar con su puesto de aviso (`orden_escalado`, nulo sin puesto).
public struct FamiliarAviso: Sendable, Equatable, Codable {
    public let id: String
    public let orden: Int?

    public init(id: String, orden: Int?) {
        self.id = id
        self.orden = orden
    }
}

public enum ReglasAviso {
    /// Tras su hora, un aviso aún sale durante 30 min (`ventanaAviso`).
    public static let ventana: Int64 = 30 * 60_000
    /// Escalones de una toma: 5 y 10 min (`ConfigEscalado` por defecto).
    public static let minutoEscalon = [1: 5, 2: 10]

    public static func toca(vence: Int64, ahora: Int64) -> Bool {
        ahora >= vence && ahora - vence <= ventana
    }

    /// Clave de un envío, como `EnvioAvisos.clave`.
    public static func clave(_ a: AvisoPendiente, miembroId: String) -> String {
        clave(motivo: a.motivo.rawValue, sujeto: a.sujeto, escalon: a.escalon, miembroId: miembroId)
    }

    public static func clave(motivo: String, sujeto: String, escalon: Int, miembroId: String) -> String {
        "\(motivo)|\(sujeto)|\(escalon)|\(miembroId)"
    }

    /// `familiaresPorPuesto`.
    public static func porPuesto(_ f: [FamiliarAviso]) -> [String] {
        let con = f.enumerated().filter { $0.element.orden != nil }
        if con.isEmpty { return f.map(\.id) }
        return con.sorted {
            let a = $0.element.orden!, b = $1.element.orden!
            return a != b ? a < b : $0.offset < $1.offset
        }.map(\.element.id)
    }

    /// `destinatariosDeEscalon`.
    public static func destinatarios(_ f: [FamiliarAviso], escalon: Int) -> [String] {
        if f.isEmpty { return [] }
        let todos = f.map(\.id)
        if escalon <= 0 { return todos }
        if f.allSatisfy({ $0.orden == nil }) { return todos }
        let orden = porPuesto(f)
        let i = escalon - 1 < orden.count ? escalon - 1 : orden.count - 1
        return [orden[i]]
    }

    // MARK: Quién avisa

    /// Sin señales del iPhone durante esto, el reloj lo da por ausente.
    public static let silencioIphone: Int64 = 10 * 60_000
    /// Con el iPhone vivo, el reloj espera esto tras el vencimiento antes de
    /// avisar él (y solo si nadie apuntó el aviso en el cartero).
    public static let esperaRespaldo: Int64 = 3 * 60_000

    /// Si el reloj debe enviar ya el aviso `a`:
    /// - Lo que nace en el reloj (ayuda pedida o «mal» contestados en el
    ///   reloj, la batería del reloj): siempre él, al momento, y sube el
    ///   `aviso_enviado` junto con el evento que lo causó, así el iPhone lo ve
    ///   ya apuntado y no lo repite.
    /// - Lo que se deduce (toma sin confirmar, ronda sin respuesta, lo que
    ///   nació en el iPhone): el iPhone manda. El reloj hace de respaldo: si
    ///   el iPhone ha dado señales hace menos de `silencioIphone`, espera
    ///   `esperaRespaldo` más; si no, avisa al vencer. En los dos casos, solo
    ///   si el aviso no está ya apuntado como enviado (`yaEnviado`).
    /// - Siempre dentro de la ventana de 30 min.
    public static func relojDebeAvisar(
        _ a: AvisoPendiente,
        nacidoEnReloj: Bool,
        yaEnviado: Bool,
        ultimaSenalIphone: Int64?,
        ahora: Int64
    ) -> Bool {
        if yaEnviado { return false }
        if nacidoEnReloj { return toca(vence: a.vence, ahora: ahora) }
        let vivo = ultimaSenalIphone.map { ahora - $0 < silencioIphone } ?? false
        let desde = a.vence + (vivo ? esperaRespaldo : 0)
        return ahora >= desde && ahora - a.vence <= ventana
    }

    /// Avisos deducidos que tocan en `ahora` (como `avisosQueTocan`, sin la
    /// zona segura ni las situaciones del día): tomas sin hacer en sus dos
    /// escalones y rondas esperadas sin ninguna respuesta a los 10 min.
    public static func deducidos(
        tomas: [TomaPrevista],
        rondas: [RondaControl],
        hechas: Set<String>,
        respondidas: Set<String>,
        ahora: Int64
    ) -> [AvisoPendiente] {
        var r = [AvisoPendiente]()
        for t in tomas where !hechas.contains(t.id) {
            for e in [1, 2] {
                let vence = t.previstaPara + Int64(minutoEscalon[e]!) * 60_000
                if toca(vence: vence, ahora: ahora) {
                    r.append(AvisoPendiente(motivo: .tomaSinConfirmar, sujeto: t.id, vence: vence, escalon: e))
                }
            }
        }
        for x in rondas where !respondidas.contains(x.id) {
            let vence = x.hora + Rondas.esperaRespuesta
            if toca(vence: vence, ahora: ahora) {
                r.append(AvisoPendiente(motivo: .rondaSinRespuesta, sujeto: x.id, vence: vence))
            }
        }
        // Orden estable: por vencimiento y, a igualdad, como se añadieron.
        return r.enumerated().sorted {
            $0.element.vence != $1.element.vence ? $0.element.vence < $1.element.vence : $0.offset < $1.offset
        }.map(\.element)
    }

    /// Niveles de dolor (`_nivelDolor` de `control_horas.dart`).
    public static let nivelDolor = ["nada": 0, "poco": 1, "mucho": 2]

    /// Lo que avisa al momento una respuesta contestada en el reloj
    /// (`ControlDelDia.avisos`): «mal» y un dolor mayor que el de la
    /// respuesta de dolor anterior del día (`dolorAntes`, 0 si no hubo).
    public static func alResponder(
        tipo: String, respuesta: String, ronda: String, dolorAntes: Int, ahora: Int64
    ) -> AvisoPendiente? {
        if tipo == "estado" && respuesta == "mal" {
            return AvisoPendiente(motivo: .estadoMal, sujeto: ronda, vence: ahora)
        }
        if tipo == "dolor", let n = nivelDolor[respuesta], n > dolorAntes {
            return AvisoPendiente(motivo: .dolorNuevo, sujeto: ronda, vence: ahora)
        }
        return nil
    }
}

// MARK: - Batería

/// Qué hacer con la batería del reloj. Al bajar del 30 % la pantalla (y la
/// frase de la familia, si la hay) le pide ponerlo a cargar; al bajar del
/// 15 % se avisa una vez a la familia por descarga. Al cargar o subir del
/// 30 %, se rearma.
public struct EstadoBateria: Sendable, Equatable, Codable {
    public static let umbralPantalla = 30
    public static let umbralAviso = 15

    /// Sujeto del aviso de esta descarga (nulo: aún no se ha avisado).
    public var sujetoAviso: String?
    /// Ya se le pidió cargarlo en esta descarga (para que la voz no se repita).
    public var pedidoCargar: Bool

    public init(sujetoAviso: String? = nil, pedidoCargar: Bool = false) {
        self.sujetoAviso = sujetoAviso
        self.pedidoCargar = pedidoCargar
    }

    public struct Decision: Sendable, Equatable {
        /// Enseñar «Ponlo a cargar».
        public let mostrar: Bool
        /// Que suene la frase (solo la primera vez en la descarga).
        public let sonar: Bool
        /// Avisar ahora a la familia.
        public let avisar: Bool
    }

    /// `nivel` de 0 a 100 (nulo si no se sabe). `nuevoSujeto` da el sujeto del
    /// aviso si toca (un ulid).
    public mutating func evaluar(nivel: Int?, cargando: Bool, nuevoSujeto: () -> String) -> Decision {
        guard let n = nivel, !cargando else {
            if cargando { self = EstadoBateria() }
            return Decision(mostrar: false, sonar: false, avisar: false)
        }
        if n >= Self.umbralPantalla {
            self = EstadoBateria()
            return Decision(mostrar: false, sonar: false, avisar: false)
        }
        let sonar = !pedidoCargar
        pedidoCargar = true
        var avisar = false
        if n < Self.umbralAviso && sujetoAviso == nil {
            sujetoAviso = nuevoSujeto()
            avisar = true
        }
        return Decision(mostrar: true, sonar: sonar, avisar: avisar)
    }
}
