import ActivityKit
import SwiftUI
import WidgetKit

private let navy = Color(red: 10/255, green: 29/255, blue: 55/255)

/// Das Zeichen wird direkt als SwiftUI-Pfad dargestellt. So muss die
/// Live-Aktivität auf dem Sperrbildschirm keine Bilddatei nachladen.
private struct ShiftLogo: View {
    let size: CGFloat

    var body: some View {
        ShiftMark()
            .fill(Color(red: 2/255, green: 29/255, blue: 59/255))
            .padding(size * 0.06)
            .frame(width: size, height: size)
            .background(.white, in: RoundedRectangle(cornerRadius: size * 0.22))
            .accessibilityHidden(true)
    }
}

/// Die Koordinaten entsprechen der 600 × 600 großen Vorlage des App-Symbols.
/// Erst am Ende skalieren wir alle Teile gemeinsam für die Dynamic Island
/// und die größere Darstellung auf dem Sperrbildschirm.
private struct ShiftMark: Shape {
    func path(in rect: CGRect) -> Path {
        var mark = Path()
        func polygon(_ points: [(CGFloat, CGFloat)]) {
            mark.addLines(points.map { CGPoint(x: $0.0, y: $0.1) })
            mark.closeSubpath()
        }

        // Krone und seitlicher Drücker der Stoppuhr.
        polygon([(187,47), (300,47), (300,88), (272,88), (272,125),
                 (216,125), (216,88), (187,88)])
        polygon([(397,105), (449,154), (428,175), (418,166), (397,189),
                 (365,160), (388,136), (377,126)])

        // Gegenläufige Bögen lassen das Zifferblatt innen und zum Stempel hin offen.
        let center = CGPoint(x: 246, y: 334)
        mark.move(to: CGPoint(x: 267, y: 553))
        mark.addArc(center: center, radius: 219, startAngle: .degrees(90),
                    endAngle: .degrees(318), clockwise: false)
        mark.addQuadCurve(to: CGPoint(x: 366, y: 200), control: CGPoint(x: 386, y: 189))
        mark.addArc(center: center, radius: 179, startAngle: .degrees(312),
                    endAngle: .degrees(90), clockwise: true)
        mark.addLine(to: CGPoint(x: 267, y: 513))
        mark.closeSubpath()

        mark.addRect(CGRect(x: 236, y: 172, width: 17, height: 40))
        mark.addRect(CGRect(x: 82, y: 325, width: 42, height: 18))
        polygon([(123,224), (135,212), (164,241), (152,253)])
        polygon([(123,445), (152,416), (164,428), (135,457)])
        polygon([(200,373), (227,316), (338,234), (257,348)])

        // Griff und beide Kanten des Stempels.
        mark.move(to: CGPoint(x: 357, y: 253))
        mark.addCurve(to: CGPoint(x: 483, y: 253), control1: CGPoint(x: 352, y: 185),
                      control2: CGPoint(x: 488, y: 185))
        mark.addLine(to: CGPoint(x: 456, y: 393))
        mark.addLine(to: CGPoint(x: 385, y: 393))
        mark.closeSubpath()
        mark.addRect(CGRect(x: 267, y: 412, width: 307, height: 80))
        mark.addRect(CGRect(x: 287, y: 511, width: 267, height: 36))

        let scale = min(rect.width, rect.height) / 600
        return mark.applying(CGAffineTransform(translationX: rect.midX, y: rect.midY)
            .scaledBy(x: scale, y: scale).translatedBy(x: -300, y: -300))
    }
}

/// iOS zeichnet die Dauer selbst weiter, auch wenn Flutter im Hintergrund ruht.
private struct DurationLabel: View {
    let start: Date
    let frozen: String?

    var body: some View {
        Group {
            if let frozen {
                Text(verbatim: frozen)
            } else {
                Text(timerInterval: start...Date.distantFuture, countsDown: false)
            }
        }
            .monospacedDigit()
            // Der Systemtimer reserviert Platz für weitere Ziffern. Deshalb
            // wird auch der Text innerhalb seiner eigenen Fläche zentriert.
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity, alignment: .center)
            .lineLimit(1)
            .minimumScaleFactor(0.65)
    }
}

@main
struct ShiftWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: ShiftAttributes.self) { context in
            HStack(spacing: 12) {
                VStack(alignment: .leading, spacing: 5) {
                    HStack(spacing: 5) {
                        ShiftLogo(size: 38)
                        Text("StempelTakt").font(.subheadline.bold())
                    }
                    Text(context.state.category).font(.headline).lineLimit(2)
                    Text(context.state.since).font(.subheadline).lineLimit(1)
                        .minimumScaleFactor(0.75)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                DurationLabel(start: context.state.timerStart ?? context.attributes.start, frozen: context.state.frozen)
                    .font(.system(size: 27, weight: .semibold, design: .rounded))
                    .frame(width: 132)
                    .padding(.vertical, 12)
                    .foregroundStyle(.white)
                    .background(navy, in: RoundedRectangle(cornerRadius: 14))
            }
            .padding(16)
            .foregroundStyle(navy)
            .activityBackgroundTint(.white)
            .activitySystemActionForegroundColor(navy)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    HStack(spacing: 4) {
                        ShiftLogo(size: 24)
                        Text("StempelTakt").font(.subheadline.bold())
                    }
                }
                DynamicIslandExpandedRegion(.trailing) {
                    DurationLabel(start: context.state.timerStart ?? context.attributes.start, frozen: context.state.frozen).font(.headline)
                        .frame(width: 96)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    HStack {
                        Text(context.state.category).lineLimit(2)
                        Spacer()
                        Text(context.state.since).foregroundStyle(.secondary)
                    }.font(.subheadline).padding(.horizontal, 6)
                }
            } compactLeading: {
                ShiftLogo(size: 20)
            } compactTrailing: {
                DurationLabel(start: context.state.timerStart ?? context.attributes.start, frozen: context.state.frozen).font(.caption)
                    .frame(width: 58)
            } minimal: {
                ShiftLogo(size: 20)
            }
        }
    }
}
