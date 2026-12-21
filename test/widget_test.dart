import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/features/analytics/analytics_screen.dart';
import 'package:stempeltakt/state/providers.dart';

void main() {
  testWidgets('Auswertung übernimmt beide Grenzen des gewählten Zeitraums', (tester) async {
    await tester.pumpWidget(ProviderScope(
      overrides: [
        currentSettingsProvider.overrideWithValue(const AppSettings()),
        shiftsProvider.overrideWith((ref) => Stream.value(const <ShiftEntry>[])),
      ],
      child: const MaterialApp(home: AnalyticsScreen()),
    ));
    await tester.pumpAndSettle();
    await tester.binding.setSurfaceSize(const Size(340, 740));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Woche'));
    await tester.pumpAndSettle();
    final period =
        find.descendant(of: find.byKey(const Key('period-label')), matching: find.byType(Text));
    final first = tester.widget<Text>(period).data;
    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(period).data, isNot(first));
    await tester.tap(find.text('Zeitraum'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('period-label')));
    await tester.pumpAndSettle();

    // Das Dialogergebnis direkt zurückgeben, damit der Test unabhängig
    // vom aktuellen Kalendermonat und der Darstellung des Pickers bleibt.
    final dialog = tester.element(find.byType(DateRangePickerDialog));
    Navigator.pop(dialog, DateTimeRange(start: DateTime(2024, 2, 28), end: DateTime(2024, 3, 1)));
    await tester.pumpAndSettle();
    expect(find.textContaining(RegExp(r'28\.02\.2024 bis .*01\.03\.2024')), findsOneWidget);
  });
}
