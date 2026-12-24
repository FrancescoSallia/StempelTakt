import ActivityKit
import Foundation

/// Beide Targets verwenden dieselben Felder. Für die Anzeige genügt der
/// Startzeitpunkt. Verdienst, Arbeitgeber und Notizen bleiben in der App.
@available(iOS 16.2, *)
struct ShiftAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        let category: String
        let since: String
        let timerStart: Date?
        let frozen: String?
    }

    let start: Date
}
