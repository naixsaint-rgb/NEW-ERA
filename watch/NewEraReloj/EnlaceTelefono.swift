import Foundation
import NewEraNucleo
import WatchConnectivity

/// Recibe del iPhone la clave del círculo y el cartero (`RelojCanal.swift`
/// manda `transferUserInfo`) y dice si el iPhone está cerca.
final class EnlaceTelefono: NSObject, WCSessionDelegate, @unchecked Sendable {
    static let compartido = EnlaceTelefono()

    func activar() {
        guard WCSession.isSupported() else { return }
        let s = WCSession.default
        s.delegate = self
        s.activate()
    }

    /// El iPhone emparejado está al alcance ahora.
    // SIN VERIFICAR: en watchOS, `isReachable` es verdadero con el iPhone
    // cerca aunque la app de iPhone no esté abierta (la documentación habla
    // de «la app complementaria»). Aquí solo se usa como señal de vida y
    // para no leer la posición del reloj cuando el iPhone está al lado.
    var iphoneCerca: Bool {
        WCSession.isSupported() && WCSession.default.activationState == .activated && WCSession.default.isReachable
    }

    private func recibir(_ d: [String: Any]) {
        var textos = [String: String]()
        for (k, v) in d {
            if let s = v as? String { textos[k] = s }
        }
        guard let datos = DatosEmparejamiento(diccionario: textos) else { return }
        Task { @MainActor in
            await ModeloReloj.compartido.emparejado(datos)
        }
    }

    // MARK: WCSessionDelegate (watchOS)

    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        if session.isReachable { Task { @MainActor in ModeloReloj.compartido.senalIphone() } }
    }

    func session(_ session: WCSession, didReceiveUserInfo userInfo: [String: Any] = [:]) {
        recibir(userInfo)
    }

    func sessionReachabilityDidChange(_ session: WCSession) {
        if session.isReachable { Task { @MainActor in ModeloReloj.compartido.senalIphone() } }
    }
}
