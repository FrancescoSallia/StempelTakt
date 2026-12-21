import 'package:stempeltakt/features/team/team_state.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/app.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/state/providers.dart';

import '../helpers/fake_settings.dart';

/// Testet die echte Startlogik mit kontrollierten Einstellungen. Leere
/// Schichtlisten und eine inaktive Sitzung ersetzen die Datenbankzugriffe der
/// Tabs.
Widget _app(FakeSettingsActions fake) => ProviderScope(
  overrides: [
    businessProvider.overrideWith((_)=>Stream.value(null)),
    settingsProvider.overrideWith((ref) => fake.stream()),
    settingsActionsProvider.overrideWithValue(fake),
    shiftsProvider.overrideWith((ref) => Stream.value(const <ShiftEntry>[])),
    activePunchProvider.overrideWith((ref) => Stream.value(null)),
  ],
  child: const StempelTaktApp(),
);

const _consented = ConsentSettings(
  agbAccepted: true,
  privacyAccepted: true,
  permissionsAccepted: true,
);

void main() {
  testWidgets('Ohne Zustimmung erscheint der Consent-Screen statt der App', (
    tester,
  ) async {
    await tester.pumpWidget(_app(FakeSettingsActions()));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('consent-continue')), findsOneWidget);
    expect(find.byKey(const Key('bottom-nav')), findsNothing);
  });

  testWidgets('Mit Zustimmung erscheint die Bottom-Navigation (Deutsch)', (
    tester,
  ) async {
    final fake = FakeSettingsActions(
      const AppSettings(consent: _consented, tourCompleted: true),
    );
    await tester.pumpWidget(_app(fake));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const Key('bottom-nav')), findsOneWidget);
    expect(find.text('Stempeln'), findsWidgets);
    expect(find.text('Kalender'), findsWidgets);
    expect(find.text('Auswertung'), findsWidgets);
    expect(find.text('Einstellungen'), findsWidgets);
  });

  testWidgets('Englisch: Bottom-Navigation wird vollständig übersetzt', (
    tester,
  ) async {
    final fake = FakeSettingsActions(
      const AppSettings(
        consent: _consented,
        tourCompleted: true,
        language: AppLanguage.en,
      ),
    );
    await tester.pumpWidget(_app(fake));
    await tester.pump();
    await tester.pump();
    expect(find.text('Punch'), findsWidgets);
    expect(find.text('Reports'), findsWidgets);
    expect(find.text('Settings'), findsWidgets);
    expect(find.text('Stempeln'), findsNothing);
  });

  testWidgets(
    'Fokus-Anleitung startet einmalig, läuft alle Schritte durch und wird als erledigt gespeichert',
    (tester) async {
      final fake = FakeSettingsActions(const AppSettings(consent: _consented));
      await tester.pumpWidget(_app(fake));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));

      expect(find.byKey(const Key('tour-card')), findsOneWidget);
      expect(
        find.text('Schritt 1 von ${TourStep.values.length}'),
        findsOneWidget,
      );

      // Jeder Schritt erhält Zeit für Tabwechsel und Scrollbewegung. Der
      // letzte Tipp muss die Tour schließen und den Abschluss speichern.
      for (var i = 0; i < TourStep.values.length; i++) {
        await tester.tap(find.byKey(const Key('tour-next')));
        await tester.pump(const Duration(milliseconds: 700));
      }

      expect(find.byKey(const Key('tour-card')), findsNothing);
      expect(fake.current.tourCompleted, isTrue);
    },
  );

  testWidgets('„Überspringen“ beendet die Anleitung ebenfalls dauerhaft', (
    tester,
  ) async {
    final fake = FakeSettingsActions(const AppSettings(consent: _consented));
    await tester.pumpWidget(_app(fake));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    await tester.tap(find.byKey(const Key('tour-skip')));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byKey(const Key('tour-card')), findsNothing);
    expect(fake.current.tourCompleted, isTrue);
  });

  testWidgets('Abgeschlossene Anleitung startet nicht erneut', (tester) async {
    final fake = FakeSettingsActions(
      const AppSettings(consent: _consented, tourCompleted: true),
    );
    await tester.pumpWidget(_app(fake));
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byKey(const Key('tour-card')), findsNothing);
  });
}
