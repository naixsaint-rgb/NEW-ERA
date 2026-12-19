import Flutter
import UIKit
import UserNotifications

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // FlutterAppDelegate reenvía los avisos de notificaciones a los plugins
    // (AlarmasCanal, plan B de alarmas en iOS < 26; y el plugin `alarm`).
    UNUserNotificationCenter.current().delegate = self as UNUserNotificationCenterDelegate
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "AlarmasCanal") {
      AlarmasCanal.register(with: registrar)
    }
    // Clave y cartero para el Apple Watch de la persona (WatchConnectivity).
    if let registrar = engineBridge.pluginRegistry.registrar(forPlugin: "RelojCanal") {
      RelojCanal.register(with: registrar)
    }
  }
}
