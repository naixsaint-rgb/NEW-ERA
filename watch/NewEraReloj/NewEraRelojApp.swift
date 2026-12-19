import SwiftUI
import UserNotifications
import WatchKit

// App del Apple Watch de la persona (plan v3, 2.3 y 4). Escrita sin Xcode:
// la compila la CI (trabajo `reloj`). Lo no confirmado en la documentación
// de Apple lleva `// SIN VERIFICAR:`. Guía: docs/vault/specs/reloj-watchos.md.

@main
struct NewEraRelojApp: App {
    @WKApplicationDelegateAdaptor(Delegado.self) private var delegado
    @StateObject private var modelo = ModeloReloj.compartido
    @Environment(\.scenePhase) private var fase

    var body: some Scene {
        WindowGroup {
            RaizVista()
                .environmentObject(modelo)
        }
        .onChange(of: fase) { _, nueva in
            if nueva == .active {
                Task { await modelo.ciclo(.abrir) }
            }
        }
    }
}

/// Arranque, tareas en segundo plano y notificaciones.
@MainActor
final class Delegado: NSObject, WKApplicationDelegate {
    /// Cada cuánto pide el reloj una tarea en segundo plano (watchOS decide;
    /// con la app en la esfera suele dar unas 4 por hora).
    // SIN VERIFICAR: el presupuesto exacto de tareas por hora en watchOS 27.
    static let intervalo: TimeInterval = 15 * 60

    let notificaciones = DelegadoNotificaciones()

    func applicationDidFinishLaunching() {
        UNUserNotificationCenter.current().delegate = notificaciones
        EnlaceTelefono.compartido.activar()
        Task { @MainActor in
            await ModeloReloj.compartido.arrancar()
            Self.programarRefresco(ModeloReloj.compartido.proximaRevision())
        }
    }

    /// Pide la siguiente tarea: a la próxima revisión de avisos si es antes
    /// de 15 min, y si no a los 15 min.
    static func programarRefresco(_ cuando: Date?) {
        let tope = Date(timeIntervalSinceNow: intervalo)
        var fecha = cuando.map { min($0, tope) } ?? tope
        if fecha < Date(timeIntervalSinceNow: 60) { fecha = Date(timeIntervalSinceNow: 60) }
        WKApplication.shared().scheduleBackgroundRefresh(withPreferredDate: fecha, userInfo: nil) { _ in }
    }

    func handle(_ backgroundTasks: Set<WKRefreshBackgroundTask>) {
        for tarea in backgroundTasks {
            if let refresco = tarea as? WKApplicationRefreshBackgroundTask {
                Task { @MainActor in
                    await ModeloReloj.compartido.ciclo(.segundoPlano)
                    Self.programarRefresco(ModeloReloj.compartido.proximaRevision())
                    refresco.setTaskCompletedWithSnapshot(false)
                }
            } else if let wc = tarea as? WKWatchConnectivityRefreshBackgroundTask {
                // Los datos llegan al delegado de WCSession; se da un margen
                // para que se entreguen antes de cerrar la tarea.
                // SIN VERIFICAR: si hace falta esperar a
                // `hasContentPending == false` (lo hacen los ejemplos de Apple).
                Task { @MainActor in
                    try? await Task.sleep(for: .seconds(5))
                    wc.setTaskCompletedWithSnapshot(false)
                }
            } else {
                tarea.setTaskCompletedWithSnapshot(false)
            }
        }
    }
}

/// Al tocar una notificación se abre la toma o la pregunta; con la app
/// delante también se enseña (y suena).
final class DelegadoNotificaciones: NSObject, UNUserNotificationCenterDelegate, @unchecked Sendable {
    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        willPresent notification: UNNotification
    ) async -> UNNotificationPresentationOptions {
        let sujeto = notification.request.content.userInfo["sujeto"] as? String
        await MainActor.run { ModeloReloj.compartido.abrir(sujeto: sujeto) }
        return [.banner, .sound]
    }

    func userNotificationCenter(
        _ center: UNUserNotificationCenter,
        didReceive response: UNNotificationResponse
    ) async {
        let sujeto = response.notification.request.content.userInfo["sujeto"] as? String
        await MainActor.run { ModeloReloj.compartido.abrir(sujeto: sujeto) }
        await ModeloReloj.compartido.ciclo(.notificacion)
    }
}
