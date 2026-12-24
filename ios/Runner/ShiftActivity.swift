import ActivityKit
import Flutter
import UIKit

enum ShiftActivity {
    static func register(with registry: FlutterPluginRegistry) {
        guard let registrar = registry.registrar(forPlugin: "ShiftActivity") else { return }
        let channel = FlutterMethodChannel(name: "stempeltakt/shift", binaryMessenger: registrar.messenger())
        channel.setMethodCallHandler { call, result in
            guard call.method == "sync" else { return result(FlutterMethodNotImplemented) }
            guard #available(iOS 16.2, *) else { return result(nil) }
            Task { @MainActor in
                do {
                    try await synchronize(call.arguments as? [String: Any])
                    result(nil)
                } catch {
                    result(FlutterError(code: "activity", message: error.localizedDescription, details: nil))
                }
            }
        }
    }

    /// Die lokale Buchung ist maßgeblich. Eine vorhandene Anzeige derselben
    /// Schicht bleibt beim erneuten Öffnen erhalten. Veraltete Anzeigen
    /// entfernen wir auch dann, wenn iOS keine neuen Aktivitäten erlaubt.
    @available(iOS 16.2, *)
    @MainActor
    private static func synchronize(_ data: [String: Any]?) async throws {
        let start = (data?["start"] as? NSNumber).map { Date(timeIntervalSince1970: $0.doubleValue / 1000) }
        var current: Activity<ShiftAttributes>?
        for activity in Activity<ShiftAttributes>.activities {
            if let start, abs(activity.attributes.start.timeIntervalSince(start)) < 0.001,
               current == nil, activity.activityState == .active {
                current = activity
            } else {
                await activity.end(nil, dismissalPolicy: .immediate)
            }
        }
        guard let start, let category = data?["category"] as? String,
              let since = data?["since"] as? String, ActivityAuthorizationInfo().areActivitiesEnabled else { return }
        // Der ursprüngliche Beginn identifiziert die Aktivität auch nach einer Pause.
        let timerStart = (data?["timerStart"] as? NSNumber).map { Date(timeIntervalSince1970: $0.doubleValue / 1000) }
        let state = ShiftAttributes.ContentState(category: category, since: since,
                                                 timerStart: timerStart, frozen: data?["frozen"] as? String)
        let content = ActivityContent(state: state, staleDate: nil)
        if let current {
            if current.content.state != state { await current.update(content) }
        } else if UIApplication.shared.applicationState == .active {
            _ = try Activity.request(attributes: ShiftAttributes(start: start), content: content, pushType: nil)
        }
    }
}
