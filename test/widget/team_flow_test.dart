import 'package:stempeltakt/features/team/team_forms.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stempeltakt/app.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/data/team_store.dart';
import 'package:stempeltakt/state/controllers.dart';
import 'package:stempeltakt/state/providers.dart';

void main() {
  testWidgets('Unternehmer einrichten, Mitarbeiter stempeln, wechseln und fortsetzen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final settings = DriftSettingsActions(db);
    await settings.setTourCompleted(true);
    await settings.acceptConsent();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const StempelTaktApp(),
      ),
    );
    Future<void> settle() async {
      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 70));
      }
    }

    Future<void> tap(String label) async {
      final target = find.text(label).last;
      await tester.ensureVisible(target);
      await tester.tap(target);
      await settle();
    }

    Future<void> fill(String name) async {
      await tester.enterText(find.byType(TextField).first, name);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await settle();
      await tester.scrollUntilVisible(
        find.text('Speichern'),
        300,
        scrollable: find.byType(Scrollable).first,
      );
      await tap('Speichern');
    }

    await settle();
    await tap('Einstellungen');
    await tap('Unternehmer');
    await fill('Studio Nord');
    await tap('Los geht’s');
    await tap('Mitarbeiter anlegen');
    await fill('Mara Roth');
    await tap('Schicht starten');
    expect((await TeamStore(db).load()).active, hasLength(1));
    await tester.tap(find.byTooltip('Pause'));
    await settle();
    await tap('Kalender');
    // Je nach Monatslänge liegt der erste Eintrag unter dem sichtbaren Raster.
    await tester.scrollUntilVisible(
      find.text('Mara Roth'),
      180,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Mara Roth'), findsWidgets);
    await tap('Auswertung');
    await tap('Einstellungen');
    await tap('Privat');
    expect(find.text('Stempeln'), findsWidgets);
    await tap('Einstellungen');
    await tap('Unternehmer');
    expect(find.byTooltip('Fortsetzen'), findsOneWidget);
    await tester.tap(find.byTooltip('Fortsetzen'));
    await settle();
    expect((await TeamStore(db).load()).active.values.single.paused, isFalse);
    await tester.pumpWidget(const SizedBox());
    await settle();
  });

  testWidgets('Teamkarten und Aktionen bleiben auf schmalen Geräten getrennt', (tester) async {
    tester.view.physicalSize = const Size(340, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    await DriftSettingsActions(db).acceptConsent();
    final store = TeamStore(db);
    await store.configure({'name': 'Studio Nord', 'guided': true});
    for (final name in ['Mara Roth', 'Paul Meyer']) {
      await store.employee(name, '', {}, {}, DateTime(2025));
    }
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const StempelTaktApp(),
      ),
    );
    await tester.pumpAndSettle();
    Rect card(String name) =>
        tester.getRect(find.ancestor(of: find.text(name), matching: find.byType(Card)));
    final first = card('Mara Roth');
    expect(card('Paul Meyer').top - first.bottom, greaterThanOrEqualTo(16));
    expect(
      first.top - tester.getBottomLeft(find.widgetWithText(OutlinedButton, 'Schicht eintragen')).dy,
      greaterThanOrEqualTo(16),
    );
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });

  testWidgets('Teamfarbe, getrennte Dialoge und bestätigtes Löschen', (tester) async {
    tester.view.physicalSize = const Size(380, 860);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    await DriftSettingsActions(db).acceptConsent();
    final store = TeamStore(db);
    await store.configure({'name': 'Studio Nord', 'guided': true});
    final start = DateTime(2024, 6, 3, 8);
    final id = await store.employee(
      'Lia',
      '',
      {'color': 2},
      {'currency': 'EUR', 'type': 'neutral'},
      start,
    );
    await store.record({id}, start, end: start.add(const Duration(hours: 8)));
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const StempelTaktApp(),
      ),
    );
    await tester.pumpAndSettle();
    final card = tester.widget<Card>(
      find.ancestor(of: find.text('Lia'), matching: find.byType(Card)),
    );
    expect((card.shape! as RoundedRectangleBorder).side.color, teamColors[2]);
    final work = (await store.load()).work.single;
    showTeamForm(tester.element(find.text('Lia')), FormKind.shift, edit: work);
    await tester.pumpAndSettle();
    Future<void> tap(Finder target) async {
      await tester.tap(target);
      await tester.pumpAndSettle();
    }

    await tap(find.byIcon(Icons.calendar_month_outlined).first);
    expect(find.byType(DatePickerDialog), findsOneWidget);
    await tap(find.text('OK'));
    expect(find.byType(TimePickerDialog), findsNothing);
    await tap(find.text('08:00'));
    expect(find.byType(TimePickerDialog), findsOneWidget);
    await tap(find.text('OK'));
    expect(find.byType(DatePickerDialog), findsNothing);
    final button = find.text('Schicht löschen');
    await tester.scrollUntilVisible(button, 200, scrollable: find.byType(Scrollable).first);
    await tap(button);
    await tap(find.text('Abbrechen'));
    expect((await store.load()).work, hasLength(1));
    await tap(button);
    await tap(find.text('Löschen'));
    expect((await store.load()).work, isEmpty);
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();
  });
}
