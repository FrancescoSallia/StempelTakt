import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stempeltakt/app.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/data/team_store.dart';
import 'package:stempeltakt/l10n/app_strings.dart';
import 'package:stempeltakt/state/controllers.dart';
import 'package:stempeltakt/state/providers.dart';

void main() {
  for (final language in AppLanguage.values) {
    testWidgets('Rechtstexte im Team auf schmalem Display – ${language.code}', (tester) async {
      tester.view.physicalSize = const Size(340, 760);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      final db = AppDatabase.inMemory();
      addTearDown(db.close);
      final settings = DriftSettingsActions(db);
      await settings.setLanguage(language);
      await settings.acceptConsent();
      await TeamStore(db).configure({'name': 'Studio Nord', 'guided': true});
      final s = AppStrings.of(language);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [databaseProvider.overrideWithValue(db)],
          child: const StempelTaktApp(),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text(s.navSettings).last);
      await tester.pumpAndSettle();
      final link = find.byKey(const Key('team-legal'));
      await tester.scrollUntilVisible(link, 120, scrollable: find.byType(Scrollable).first);
      await tester.tap(link);
      await tester.pumpAndSettle();
      expect(find.text(s.privacyHeading), findsOneWidget);
      expect(find.textContaining(legalContact), findsWidgets);
      for (final (label, heading) in [
        (s.legalTabAgb, s.agbHeading),
        (s.legalTabStore, s.storeHeading),
      ]) {
        final tab = find.text(label).last;
        await tester.ensureVisible(tab);
        await tester.pumpAndSettle();
        await tester.tap(tab);
        await tester.pumpAndSettle();
        expect(find.text(heading), findsOneWidget);
      }
      await tester.tap(find.text(s.close));
      await tester.pumpAndSettle();
      expect(find.text(s.storeHeading), findsNothing);
      await tester.pumpWidget(const SizedBox());
      await tester.pumpAndSettle();
    });
  }
}
