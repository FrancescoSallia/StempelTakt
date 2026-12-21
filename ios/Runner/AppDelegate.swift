import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    // SQLite legt die Datenbank beim ersten Zugriff und Hilfsdateien
    // zeitweise neu an. Vor dem Hintergrundwechsel erneut ausschließen.
    excludeLocalDatabase()
    NotificationCenter.default.addObserver(
      self, selector: #selector(excludeLocalDatabase),
      name: UIApplication.didEnterBackgroundNotification, object: nil)
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  @objc private func excludeLocalDatabase() {
    guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else { return }
    var options = URLResourceValues()
    options.isExcludedFromBackup = true
    for suffix in ["", "-wal", "-shm", "-journal"] {
      var file = directory.appendingPathComponent("stempeltakt.sqlite" + suffix)
      guard FileManager.default.fileExists(atPath: file.path) else { continue }
      do {
        try file.setResourceValues(options)
      } catch {
        NSLog("StempelTakt: Backup-Ausschluss fehlgeschlagen.")
      }
    }
  }

  // Sobald Flutter die Engine bereitstellt, registrieren wir die nativen
  // Plugins bei genau dieser Engine. So kann Dart auf die iOS-Dienste
  // zugreifen.
  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
    ShiftActivity.register(with: engineBridge.pluginRegistry)
  }
}
