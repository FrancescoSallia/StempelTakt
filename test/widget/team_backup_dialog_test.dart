import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/features/team/team_backup.dart';
import 'package:stempeltakt/l10n/app_strings.dart';

void main() {
  testWidgets('Teamsicherung prüft Länge, Übereinstimmung und Sichtbarkeit', (tester) async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: Text('Team'))));
    final context = tester.element(find.text('Team'));
    final strings = AppStrings.of(AppLanguage.de);
    final fields = find.byType(TextField);
    bool hidden(int i) => tester.widget<TextField>(fields.at(i)).obscureText;
    bool enabled() => tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'OK')).enabled;
    Future<void> enter(int i, String value) async {
      await tester.enterText(fields.at(i), value);
      await tester.pumpAndSettle();
    }

    final dialog = backupDialog(context, db, strings, true);
    await tester.pumpAndSettle();
    expect(fields, findsNWidgets(2));
    expect(
      tester.getTopLeft(fields.last).dy - tester.getBottomLeft(fields.first).dy,
      greaterThanOrEqualTo(20),
    );
    expect(hidden(0), isTrue);
    expect(hidden(1), isTrue);
    await enter(0, 'abc');
    await enter(1, 'abc');
    expect(enabled(), isFalse);
    await enter(0, 'abcd');
    expect(enabled(), isFalse);
    expect(find.text('Die Passwörter stimmen nicht überein.'), findsOneWidget);
    await enter(1, 'abcd');
    expect(enabled(), isTrue);
    await tester.tap(find.byTooltip('Passwort anzeigen').first);
    await tester.pumpAndSettle();
    expect(hidden(0), isFalse);
    expect(hidden(1), isTrue);
    await tester.tap(find.byTooltip('Passwort verbergen'));
    await tester.pumpAndSettle();
    expect(hidden(0), isTrue);
    await tester.tap(find.text('Abbrechen'));
    await tester.pumpAndSettle();
    await dialog;

    final restore = backupDialog(context, db, strings, false);
    await tester.pumpAndSettle();
    expect(fields, findsOneWidget);
    expect(hidden(0), isTrue);
    await enter(0, 'abcd');
    expect(enabled(), isTrue);
    await tester.tap(find.text('Abbrechen'));
    await tester.pumpAndSettle();
    await restore;
  });
}
