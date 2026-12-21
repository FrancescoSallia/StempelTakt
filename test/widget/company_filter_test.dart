import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/features/analytics/analytics_screen.dart';
import 'package:stempeltakt/state/providers.dart';

void main() {
  testWidgets('Auswertung wechselt zwischen allen, einer Firma und alten Einträgen',
      (tester) async {
    const settings = AppSettings(profile: WorkProfile(companies: ['Nord']));
    final now = DateTime.now();
    final shifts = [
      for (final name in ['Nord', 'Süd', ''])
        ShiftEntry(
            id: name,
            company: name,
            start: now,
            end: now.add(const Duration(hours: 2)),
            createdAt: now,
            pay: settings.pay,
            category: ShiftCategory.regular,
            source: ShiftSource.manual)
    ];
    await tester.pumpWidget(ProviderScope(overrides: [
      currentSettingsProvider.overrideWithValue(settings),
      shiftsProvider.overrideWith((ref) => Stream.value(shifts)),
    ], child: const MaterialApp(home: AnalyticsScreen())));
    await tester.pumpAndSettle();
    expect(find.text('3 Schichten'), findsOneWidget);
    for (final name in ['Süd', 'Ohne Zuordnung', 'Alle Unternehmen']) {
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text(name).last);
      await tester.pumpAndSettle();
      expect(find.text(name), findsWidgets);
      expect(find.text(name == 'Alle Unternehmen' ? '3 Schichten' : '1 Schicht'), findsOneWidget);
    }
  });
}
