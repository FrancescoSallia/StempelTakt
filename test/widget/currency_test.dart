import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/formatters.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/core/time_calculator.dart';
import 'package:stempeltakt/features/common/entry_field.dart';
import 'package:stempeltakt/features/settings/profile_screen.dart';
import 'package:stempeltakt/l10n/app_strings.dart';
import 'package:stempeltakt/state/providers.dart';

import '../helpers/fake_settings.dart';

void main() {
  test('Alle Währungen lassen sich sprachunabhängig speichern und laden', () {
    for (final currency in AppCurrency.values) {
      expect(AppCurrency.fromCode(currency.code), currency);
      for (final language in AppLanguage.values) {
        expect(AppStrings.of(language).currencyName(currency), isNotEmpty);
      }
    }
    expect(AppCurrency.fromCode(null), AppCurrency.eur);
    expect(AppCurrency.fromCode('???'), AppCurrency.eur);
    expect(formatCurrency(1234.5, AppLanguage.de, AppCurrency.chf), '1.234,50 CHF');
    expect(formatCurrency(1234.5, AppLanguage.en, AppCurrency.usd), r'$1,234.50');
  });

  test('Die Währung bestimmt die Kommastellen für Eingabe und Abrechnung', () {
    String input(AppCurrency currency) => RateFormatter(AppLanguage.de, currency)
        .formatEditUpdate(TextEditingValue.empty, const TextEditingValue(text: '1550'))
        .text;
    expect(input(AppCurrency.jpy), '1550');
    expect(input(AppCurrency.gbp), '15,50');
    expect(input(AppCurrency.kwd), '1,550');
    expect(earningsInMinorUnits(30, 1.13, AppCurrency.chf), 57);
    expect(earningsInMinorUnits(30, 101, AppCurrency.jpy), 51);
    expect(earningsInMinorUnits(30, 1.551, AppCurrency.kwd), 776);
  });

  for (final setup in [true, false]) {
    testWidgets('Währung speichern ohne Wechselkurs, Einrichtung = $setup', (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final fake = FakeSettingsActions(const AppSettings(hourlyRate: 21.75));
      await tester.pumpWidget(ProviderScope(overrides: [
        currentSettingsProvider.overrideWithValue(fake.current),
        settingsActionsProvider.overrideWithValue(fake),
      ], child: MaterialApp(home: ProfileScreen(setup: setup))));
      await tester.ensureVisible(find.byKey(const Key('profile-currency')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('profile-currency')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('CHF · Schweizer Franken').last);
      await tester.pumpAndSettle();
      expect(find.text('Stundensatz (CHF)'), findsOneWidget);
      expect(find.text('21,75'), findsOneWidget);
      final button = find.byKey(const Key('profile-save'));
      await tester.scrollUntilVisible(button, 260, scrollable: find.byType(Scrollable).first);
      await tester.pumpAndSettle();
      await tester.ensureVisible(button);
      await tester.pumpAndSettle();
      await tester.tap(button);
      await tester.pumpAndSettle();
      expect(fake.current.profile.currency, AppCurrency.chf);
      expect(fake.current.hourlyRate, 21.75);
    });
  }
}
