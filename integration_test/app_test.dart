// Plattform-Test auf echtem Gerät/Emulator (Android) bzw. Simulator (iOS):
//   flutter test integration_test -d <device-id>
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:stempeltakt/app.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/state/providers.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'Kompletter Ablauf: Consent → Tour → Stempeln → Sprache wechseln',
    (tester) async {
      // Frische In-Memory-DB, damit der Test unabhängig vom Gerätezustand ist.
      final db = AppDatabase.inMemory();
      addTearDown(db.close);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: const StempelTaktApp(),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Pflicht-Zustimmung
      final continueButton = find.byKey(const Key('consent-continue'));
      expect(tester.widget<FilledButton>(continueButton).onPressed, isNull);
      for (final key in [
        'consent-agb',
        'consent-privacy',
        'consent-permissions',
      ]) {
        await tester.ensureVisible(find.byKey(Key(key)));
        await tester.tap(find.byKey(Key(key)));
        await tester.pump();
      }
      await tester.tap(continueButton);
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('setup-skip')));
      await tester.pumpAndSettle();

      // 2. Einmalige Fokus-Anleitung → überspringen
      expect(find.byKey(const Key('tour-card')), findsOneWidget);
      await tester.tap(find.byKey(const Key('tour-skip')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('tour-card')), findsNothing);

      // 3. Stempeln: starten und beenden
      await tester.tap(find.byKey(const Key('punch-button')));
      await tester.pump(const Duration(milliseconds: 500));
      // Während der laufenden Schicht pulsiert die Schaltfläche dauerhaft.
      // Deshalb oben nur eine feste Zeit voranschreiten, statt auf das Ende
      // aller Animationen zu warten.
      expect(find.text('Schicht beenden'), findsOneWidget);
      await tester.tap(find.byKey(const Key('punch-button')));
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.text('Schicht starten'), findsOneWidget);
      expect((await db.watchShifts().first).length, 1);

      // 4. Sprache in den Einstellungen umschalten
      await tester.tap(find.text('Einstellungen').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('English'));
      await tester.pumpAndSettle();
      expect(find.text('Settings'), findsWidgets);
      expect(find.text('Einstellungen'), findsNothing);

      // 5. Anleitung erneut abspielen
      await tester.ensureVisible(find.byKey(const Key('replay-tour')));
      await tester.tap(find.byKey(const Key('replay-tour')));
      await tester.pump(const Duration(seconds: 1));
      expect(find.byKey(const Key('tour-card')), findsOneWidget);
    },
  );
}
