import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/features/shifts/shift_editor_sheet.dart';
import 'package:stempeltakt/state/providers.dart';

void main() {
  testWidgets('Überstunden ergänzen erhält Stempelzeiten und ursprünglichen Satz', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final shift = ShiftEntry(
        id: '1',
        start: DateTime(2026, 12, 15, 8, 0, 45),
        end: DateTime(2026, 12, 15, 18, 0, 11),
        category: ShiftCategory.regular,
        source: ShiftSource.punch,
        createdAt: DateTime(2026, 12, 15, 18),
        pay: (rate: 23.0, currency: AppCurrency.chf, type: RateType.gross));
    await tester.runAsync(() => db.insertShift(shift));
    await tester.pumpWidget(ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(db),
          currentSettingsProvider.overrideWithValue(const AppSettings())
        ],
        child: MaterialApp(
            home: Scaffold(
                body: Builder(
                    builder: (context) => TextButton(
                        onPressed: () => showShiftEditor(context, shift: shift),
                        child: const Text('Öffnen')))))));
    await tester.tap(find.text('Öffnen'));
    await tester.pumpAndSettle();
    final input = find.byKey(const Key('overtime-input'));
    await tester.ensureVisible(input);
    await tester.enterText(input, '12');
    await tester.pumpAndSettle();
    expect(find.textContaining('Bitte prüfen Sie die Überstunden'), findsOneWidget);
    await tester.enterText(input, '1:30');
    await tester.pumpAndSettle();
    final save = find.text('Speichern');
    await tester.ensureVisible(save);
    await tester.pumpAndSettle();
    await tester.tap(save);
    await tester.pumpAndSettle();
    final entry = await tester.runAsync(() async => (await db.watchShifts().first).single);
    expect(entry?.recordedOvertime, 90);
    expect(entry?.start, shift.start);
    expect(entry?.end, shift.end);
    expect(entry?.pay, shift.pay);
  });
}
