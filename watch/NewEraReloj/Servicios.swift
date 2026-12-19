import AVFoundation
import CoreLocation
import Foundation
import NewEraNucleo
import UserNotifications
import WatchKit

/// Una lectura de posición (solo números: se pasa entre hilos).
struct Posicion: Sendable {
    let lat: Double
    let lon: Double
    let precision: Double
}

/// Una sola lectura de CoreLocation, con tiempo máximo.
@MainActor
final class Ubicador: NSObject, CLLocationManagerDelegate {
    private let gestor = CLLocationManager()
    private var esperando: CheckedContinuation<Posicion?, Never>?

    override init() {
        super.init()
        gestor.delegate = self
        gestor.desiredAccuracy = kCLLocationAccuracyHundredMeters
    }

    func pedirPermiso() {
        if gestor.authorizationStatus == .notDetermined { gestor.requestWhenInUseAuthorization() }
    }

    var autorizado: Bool {
        let s = gestor.authorizationStatus
        return s == .authorizedWhenInUse || s == .authorizedAlways
    }

    /// Una posición, o nula sin permiso o si no llega en `segundos`.
    // SIN VERIFICAR: que `requestLocation()` entregue posición dentro de una
    // tarea de segundo plano con permiso «al usar la app» en watchOS.
    func leer(segundos: Double = 15) async -> Posicion? {
        guard autorizado, esperando == nil else { return nil }
        return await withCheckedContinuation { (c: CheckedContinuation<Posicion?, Never>) in
            esperando = c
            gestor.requestLocation()
            Task { @MainActor in
                try? await Task.sleep(for: .seconds(segundos))
                self.terminar(nil)
            }
        }
    }

    private func terminar(_ p: Posicion?) {
        esperando?.resume(returning: p)
        esperando = nil
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let l = locations.last else { return }
        let p = Posicion(lat: l.coordinate.latitude, lon: l.coordinate.longitude, precision: max(0, l.horizontalAccuracy))
        Task { @MainActor in self.terminar(p) }
    }

    nonisolated func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        Task { @MainActor in self.terminar(nil) }
    }
}

/// Reproduce las frases grabadas por la familia (archivos `frase-…`).
@MainActor
final class Voz {
    private var reproductor: AVAudioPlayer?

    func sonar(_ archivo: String?) {
        guard let archivo else { return }
        do {
            // SIN VERIFICAR: que `.playback` suene por el altavoz del reloj sin
            // auriculares (watchOS reserva el audio largo a los auriculares;
            // una frase de pocos segundos debería sonar por el altavoz).
            try AVAudioSession.sharedInstance().setCategory(.playback, mode: .default)
            let r = try AVAudioPlayer(contentsOf: Almacen.url(archivo))
            r.play()
            reproductor = r
        } catch {
            reproductor = nil
        }
    }

    func parar() {
        reproductor?.stop()
        reproductor = nil
    }
}

/// Batería del reloj.
@MainActor
enum Bateria {
    static func leer() -> (nivel: Int?, cargando: Bool) {
        let d = WKInterfaceDevice.current()
        d.isBatteryMonitoringEnabled = true
        let n = d.batteryLevel
        let estado = d.batteryState
        return (n < 0 ? nil : Int((n * 100).rounded()), estado == .charging || estado == .full)
    }
}

/// Notificaciones locales con sonido programadas en el propio reloj.
enum Notificaciones {
    static let prefijo = "newera."

    static func pedirPermiso() async {
        _ = try? await UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound])
    }

    /// Deja programadas exactamente las del plan (quita las que sobran).
    static func reprogramar(_ plan: [NotificacionPlaneada], titulo: @Sendable (NotificacionPlaneada) -> (String, String)) async {
        let centro = UNUserNotificationCenter.current()
        let pendientes = await centro.pendingNotificationRequests().map(\.identifier).filter { $0.hasPrefix(prefijo) }
        let quiero = Set(plan.map { prefijo + $0.id })
        let sobran = pendientes.filter { !quiero.contains($0) }
        if !sobran.isEmpty { centro.removePendingNotificationRequests(withIdentifiers: sobran) }
        let ya = Set(pendientes)
        for n in plan where !ya.contains(prefijo + n.id) {
            let c = UNMutableNotificationContent()
            let (t, cuerpo) = titulo(n)
            c.title = t
            c.body = cuerpo
            c.sound = .default
            // SIN VERIFICAR: que `.timeSensitive` pase el modo Concentración
            // del reloj sin la capacidad «Time Sensitive Notifications».
            c.interruptionLevel = .timeSensitive
            c.userInfo = ["sujeto": n.sujeto, "tipo": n.tipo.rawValue]
            let fecha = Date(timeIntervalSince1970: Double(n.fecha) / 1000)
            let partes = Calendar.current.dateComponents([.year, .month, .day, .hour, .minute, .second], from: fecha)
            let disparo = UNCalendarNotificationTrigger(dateMatching: partes, repeats: false)
            try? await centro.add(UNNotificationRequest(identifier: prefijo + n.id, content: c, trigger: disparo))
        }
    }

    /// Quita las de un sujeto (toma confirmada, ronda contestada) y las que
    /// ya se ven en pantalla.
    static func quitar(sujeto: String) async {
        let centro = UNUserNotificationCenter.current()
        let ids = await centro.pendingNotificationRequests().map(\.identifier)
            .filter { $0.hasPrefix(prefijo + sujeto + "#") }
        centro.removePendingNotificationRequests(withIdentifiers: ids)
        let entregadas = await centro.deliveredNotifications().map(\.request.identifier)
            .filter { $0.hasPrefix(prefijo + sujeto + "#") }
        centro.removeDeliveredNotifications(withIdentifiers: entregadas)
    }
}
