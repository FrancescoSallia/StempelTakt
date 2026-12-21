import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/features/consent/consent_screen.dart';
import 'package:stempeltakt/state/providers.dart';

import '../helpers/fake_settings.dart';

Widget _app(FakeSettingsActions fake, Widget home) => ProviderScope(
  overrides: [
    settingsProvider.overrideWith((ref) => fake.stream()),
    settingsActionsProvider.overrideWithValue(fake),
  ],
  child: MaterialApp(home: home),
);

bool _enabled(WidgetTester t) =>
    t
        .widget<FilledButton>(find.byKey(const Key('consent-continue')))
        .onPressed !=
    null;

void main() {
  testWidgets(
    'Weiter-Button ist erst aktiv, wenn alle drei Häkchen gesetzt sind',
    (tester) async {
      final fake = FakeSettingsActions();
      await tester.pumpWidget(_app(fake, const ConsentScreen()));
      await tester.pump();

      expect(_enabled(tester), isFalse);

      for (final key in ['consent-agb', 'consent-privacy']) {
        await tester.ensureVisible(find.byKey(Key(key)));
        await tester.tap(find.byKey(Key(key)));
        await tester.pump();
        expect(
          _enabled(tester),
          isFalse,
          reason: 'nach $key noch nicht alle gesetzt',
        );
      }

      await tester.ensureVisible(find.byKey(const Key('consent-permissions')));
      await tester.tap(find.byKey(const Key('consent-permissions')));
      await tester.pump();
      expect(_enabled(tester), isTrue);

      await tester.tap(find.byKey(const Key('consent-continue')));
      await tester.pump();
      expect(fake.current.consent.isComplete, isTrue);
      expect(fake.current.consent.acceptedAt, isNotNull);
    },
  );

  testWidgets('Entfernen eines Häkchens deaktiviert „Weiter“ wieder', (
    tester,
  ) async {
    final fake = FakeSettingsActions();
    await tester.pumpWidget(_app(fake, const ConsentScreen()));
    await tester.pump();
    for (final key in [
      'consent-agb',
      'consent-privacy',
      'consent-permissions',
    ]) {
      await tester.ensureVisible(find.byKey(Key(key)));
      await tester.tap(find.byKey(Key(key)));
      await tester.pump();
    }
    expect(_enabled(tester), isTrue);
    await tester.tap(find.byKey(const Key('consent-agb')));
    await tester.pump();
    expect(_enabled(tester), isFalse);
  });

  testWidgets('Sprachumschaltung: Deutsch → English ändert alle Texte', (
    tester,
  ) async {
    final fake = FakeSettingsActions();
    await tester.pumpWidget(_app(fake, const ConsentScreen()));
    await tester.pump();

    expect(find.text('Willkommen bei StempelTakt'), findsOneWidget);
    expect(find.text('Weiter'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pump();
    await tester.pump();

    expect(fake.current.language, AppLanguage.en);
    expect(find.text('Welcome to StempelTakt'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
    expect(find.text('Willkommen bei StempelTakt'), findsNothing);
  });
}
