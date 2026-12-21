import 'dart:io';
import 'package:drift/native.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPicker;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/core/report_builder.dart';
import 'package:stempeltakt/core/voice_parser.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/features/analytics/analytics_screen.dart';
import 'package:stempeltakt/features/analytics/pdf_report_service.dart';
import 'package:stempeltakt/features/calendar/calendar_screen.dart';
import 'package:stempeltakt/features/settings/erase_data.dart';
import 'package:stempeltakt/l10n/app_strings.dart';
import 'package:stempeltakt/state/controllers.dart';
import 'package:stempeltakt/state/providers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final start = DateTime(2024, 2, 29, 8);

  Future<void> seed(AppDatabase db) async {
    await DriftSettingsActions(db)
        .saveProfile(const WorkProfile(name: 'Test', companies: ['Roma']), 22);
    await DriftSettingsActions(db).acceptConsent();
    final actions = ShiftActions(db, clock: () => start);
    await actions.addShift(
        start: start,
        end: start.add(const Duration(hours: 8)),
        company: 'Roma',
        category: ShiftCategory.early,
        source: ShiftSource.manual,
        note: 'Nota',
        overtimeMinutes: 60);
    await actions.startPunch(ShiftCategory.late, company: 'Roma');
  }

  test('Erneutes Öffnen behält Profil, Schicht, Einwilligung und laufende Zeit', () async {
    final dir = await Directory.systemTemp.createTemp('stempeltakt_update');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/test.sqlite');
    final first = AppDatabase(NativeDatabase(file));
    await seed(first);
    await first.close();
    final db = AppDatabase(NativeDatabase(file));
    addTearDown(db.close);
    final settings = await db.loadSettings();
    expect(settings.profile.name, 'Test');
    expect(settings.consent.isComplete, isTrue);
    expect((await db.watchActivePunch().first)!.startedAt, start);
    final shifts = await db.watchShifts().first;
    expect(shifts.single.note, 'Nota');
    expect(shifts.single.recordedOvertime, 60);
    expect(shifts.single.pay.rate, 22);
    await DriftSettingsActions(db).setLanguage(AppLanguage.it);
    expect((await db.loadSettings()).language, AppLanguage.it);
    final s = AppStrings.of(AppLanguage.it);
    final report = buildReport(
        s: s,
        lang: s.language,
        periodLabel: 'Febbraio',
        shifts: shifts,
        settings: settings,
        generatedAt: start);
    expect(report.metaLines, contains('Nome: Test'));
    expect(report.rows.single, contains('176,00 €'));
    expect((await PdfReportService().build(report)).length, greaterThan(1000));
    final voice = parseVoiceCommand('Ieri da Roma dalle 8 alle 18, di cui due ore di straordinario',
        profile: settings.profile, now: start);
    expect(voice.company, 'Roma');
    expect(voice.date.day, 28);
    expect(voice.overtimeMinutes, 120);
    await db.eraseLocalData();
    expect(await db.watchShifts().first, isEmpty);
    expect(await db.watchActivePunch().first, isNull);
    final reset = await db.loadSettings();
    expect(reset.profile.name, isEmpty);
    expect(reset.profile.companies, isEmpty);
    expect(reset.consent.isComplete, isFalse);
    expect(reset.hourlyRate, const AppSettings().hourlyRate);
  });

  test('Abgebrochenes Löschen setzt alle Tabellen gemeinsam zurück', () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    await seed(db);
    // Ein Fehler nach den Schichten muss auch die laufende Sitzung retten.
    await db.customStatement(
        "CREATE TRIGGER stop_reset BEFORE DELETE ON settings_rows BEGIN SELECT RAISE(ABORT, 'Test'); END");
    await expectLater(db.eraseLocalData(), throwsA(isA<Exception>()));
    expect((await db.watchShifts().first).single.note, 'Nota');
    expect((await db.watchActivePunch().first)!.company, 'Roma');
    expect((await db.loadSettings()).profile.name, 'Test');
  });

  test('Italienisches Datum und ausgeschriebene Zeiten', () {
    final voice = parseVoiceCommand('Il 29/02/2024 dalle nove alle diciassette');
    expect(voice.start, DateTime(2024, 2, 29, 9));
    expect(voice.end, DateTime(2024, 2, 29, 17));
  });

  testWidgets('Falsches Wort und Abbrechen behalten Daten, LÖSCHEN mit Bestätigung löscht',
      (tester) async {
    bool? result;
    await tester.pumpWidget(MaterialApp(
        home: Scaffold(
            body: Builder(
                builder: (context) => TextButton(
                    onPressed: () async {
                      result = await showEraseConfirmation(context, AppStrings.of(AppLanguage.de));
                    },
                    child: const Text('Dialog'))))));
    final button = find.byKey(const Key('erase-confirm'));
    for (final confirm in [false, true]) {
      await tester.tap(find.text('Dialog'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'LÖSCHEN!');
      await tester.pump();
      expect(tester.widget<FilledButton>(button).onPressed, isNull);
      await tester.enterText(find.byType(TextField), 'LÖSCHEN');
      await tester.pump();
      expect(tester.widget<FilledButton>(button).onPressed, isNotNull);
      await tester.tap(confirm ? button : find.text('Abbrechen'));
      await tester.pumpAndSettle();
      expect(result, confirm);
    }
  });

  Widget screen(Widget child, List<ShiftEntry> shifts) => ProviderScope(overrides: [
        currentSettingsProvider.overrideWithValue(const AppSettings()),
        shiftsProvider.overrideWith((_) => Stream.value(shifts)),
      ], child: MaterialApp(home: child));

  testWidgets('Kalender scrollt zum Vorjahr und Heute zeigt beide Farben', (tester) async {
    final now = DateTime.now();
    final today = find.byKey(ValueKey('day-${toDateIso(now)}'));
    await tester.pumpWidget(screen(const CalendarScreen(), [
      ShiftEntry(
          id: '1',
          start: now,
          end: now.add(const Duration(hours: 1)),
          createdAt: now,
          pay: const AppSettings().pay,
          category: ShiftCategory.regular,
          source: ShiftSource.punch)
    ]));
    await tester.pumpAndSettle();
    final box = tester.widget<Container>(today).decoration! as BoxDecoration;
    expect(box.gradient!.colors.length, 2);
    await tester.tap(find.byKey(const Key('pick-month')));
    await tester.pumpAndSettle();
    final year = tester.widget<CupertinoPicker>(find.byType(CupertinoPicker).last);
    year.scrollController!.jumpToItem(now.year - 2);
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('month-confirm')));
    await tester.pumpAndSettle();
    expect(today, findsNothing);
    expect(find.textContaining('${now.year - 1}'), findsWidgets);
    await tester.tap(find.byKey(const Key('calendar-today')));
    await tester.pumpAndSettle();
    expect(today, findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('Deutsche Gerätesprache im Exportdialog', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('de', 'DE');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    await tester.pumpWidget(screen(const AnalyticsScreen(), []));
    await tester.pumpAndSettle();
    final export = find.byKey(const Key('export-pdf'));
    await tester.scrollUntilVisible(export, 150, scrollable: find.byType(Scrollable).first);
    await tester.ensureVisible(export);
    await tester.pumpAndSettle();
    await tester.tap(export);
    await tester.pumpAndSettle();
    expect(find.text('PDF teilen oder speichern'), findsOneWidget);
    await tester.tap(find.text('Abbrechen'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });
}
