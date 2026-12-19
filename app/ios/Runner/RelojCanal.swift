import Flutter
import UIKit
import WatchConnectivity

// Escrito sin Xcode; lo compila la CI (trabajo `ios`). Contrato en
// docs/vault/specs/reloj-watchos.md y app/lib/core/plataforma/reloj/enlace_reloj.dart.

/// Canal `newera/reloj`: pasa al Apple Watch de la persona la clave del
/// círculo, los ids y el cartero por WatchConnectivity.
///
/// - `enviar` `{f, clave, versionClave, circuloId, personaId, url, claveAnon,
///   dispositivo, zona}` (todo texto) -> `{ok: Bool, motivo?: "sin_reloj" |
///   "sin_app" | "sin_sesion"}`.
///
/// Se usa `transferUserInfo`: el sistema lo guarda en cola y lo entrega
/// aunque el reloj esté lejos o la app del reloj cerrada, y se cancela la
/// transferencia anterior si aún no salió (solo vale la última). No se
/// guarda nada en disco desde aquí: si la sesión aún no está activa, se
/// guarda en memoria y se manda al activarse.
// SIN VERIFICAR: cómo protege el sistema en disco la cola de
// `transferUserInfo` mientras no se entrega (la documentación no lo dice).
final class RelojCanal: NSObject, FlutterPlugin, WCSessionDelegate {
  private static let instancia = RelojCanal()

  /// Último envío pedido mientras la sesión no estaba activa.
  private var pendiente: [String: String]?
  private let cola = DispatchQueue(label: "newera.reloj")

  static func register(with registrar: FlutterPluginRegistrar) {
    let canal = FlutterMethodChannel(name: "newera/reloj", binaryMessenger: registrar.messenger())
    registrar.addMethodCallDelegate(instancia, channel: canal)
    if WCSession.isSupported() {
      let s = WCSession.default
      s.delegate = instancia
      s.activate()
    }
  }

  func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    guard call.method == "enviar" else {
      result(FlutterMethodNotImplemented)
      return
    }
    guard let args = call.arguments as? [String: Any] else {
      result(FlutterError(code: "argumentos", message: "falta el mapa", details: nil))
      return
    }
    var datos = [String: String]()
    for (k, v) in args {
      if let s = v as? String { datos[k] = s }
    }
    guard WCSession.isSupported() else {
      result(["ok": false, "motivo": "sin_reloj"])
      return
    }
    let s = WCSession.default
    guard s.activationState == .activated else {
      cola.sync { pendiente = datos }
      result(["ok": false, "motivo": "sin_sesion"])
      return
    }
    result(Self.mandar(datos, sesion: s))
  }

  private static func mandar(_ datos: [String: String], sesion s: WCSession) -> [String: Any] {
    guard s.isPaired else { return ["ok": false, "motivo": "sin_reloj"] }
    guard s.isWatchAppInstalled else { return ["ok": false, "motivo": "sin_app"] }
    for t in s.outstandingUserInfoTransfers where t.isTransferring {
      t.cancel()
    }
    s.transferUserInfo(datos)
    return ["ok": true]
  }

  // MARK: WCSessionDelegate (iOS)

  func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
    guard activationState == .activated else { return }
    let datos: [String: String]? = cola.sync {
      let d = pendiente
      pendiente = nil
      return d
    }
    if let datos { _ = Self.mandar(datos, sesion: session) }
  }

  func sessionDidBecomeInactive(_ session: WCSession) {}

  func sessionDidDeactivate(_ session: WCSession) {
    // Cambio de reloj: se activa la sesión con el nuevo.
    session.activate()
  }
}
