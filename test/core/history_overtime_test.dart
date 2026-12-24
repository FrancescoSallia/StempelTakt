import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/core/report_builder.dart';
import 'package:stempeltakt/core/time_calculator.dart';
import 'package:stempeltakt/core/voice_parser.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/features/analytics/pdf_report_service.dart';
import 'package:stempeltakt/l10n/app_strings.dart';
import 'package:stempeltakt/state/controllers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final start = DateTime(2026, 12, 14, 8);
  const chf = WorkProfile(currency: AppCurrency.chf, rateType: RateType.gross);
  const usd = WorkProfile(currency: AppCurrency.usd);
  test('Einstempeln, App schließen, Profil ändern und später ausstempeln', () async {
    final dir = await Directory.systemTemp.createTemp('stempeltakt_restart');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/session.sqlite');
    final first = AppDatabase(NativeDatabase(file));
    await DriftSettingsActions(first).saveProfile(chf, 25);
    await ShiftActions(first, clock: () => start).startPunch(ShiftCategory.regular);
    await first.close();

    // Zweite Verbindung ohne gemeinsamen Arbeitsspeicher simuliert den Neustart.
    final db = AppDatabase(NativeDatabase(file));
    addTearDown(db.close);
    await DriftSettingsActions(db).saveProfile(usd, 12);
    final active = (await db.watchActivePunch().first)!;
    expect(active.startedAt, start);
    final actions = ShiftActions(db, clock: () => DateTime(2026, 12, 14, 18));
    final entry = await actions.stopPunch(active);
    expect(entry.pay, (rate: 25.0, currency: AppCurrency.chf, type: RateType.gross));
    expect(entry.end.difference(entry.start).inHours, 10);
    expect(await db.watchActivePunch().first, isNull);
    await actions.updateShift(entry.copyWith(note: 'Ruhetag', overtimeMinutes: 120));
    await actions.addShift(
      start: start.add(const Duration(days: 1)),
      end: DateTime(2026, 12, 15, 12),
      category: ShiftCategory.overtime,
      source: ShiftSource.voice,
    );
    final shifts = await db.watchShifts().first;
    final settings = await db.loadSettings();
    final summary = summarizeShifts(shifts, settings.rounding);
    expect(summary.totalRawMinutes, 14 * 60);
    expect(summary.overtimeMinutes, 360);
    expect(summary.earningsByGroup[(currency: AppCurrency.chf, type: RateType.gross)], 250);
    expect(summary.earningsByGroup[(currency: AppCurrency.usd, type: RateType.neutral)], 48);
    final report = buildReport(
      s: AppStrings.of(AppLanguage.de),
      lang: AppLanguage.de,
      periodLabel: '14.12.2026 - 20.12.2026',
      shifts: shifts,
      settings: settings,
      generatedAt: start,
    );
    expect(report.rows.first, contains('25,00 CHF (Brutto)'));
    expect(report.rows.first, contains('2:00 h'));
    expect(report.rows.first.last, 'Ruhetag');
    expect(report.totalLine, contains('250,00 CHF'));
    expect(report.totalLine, contains(r'48,00 $'));
    expect(report.summaryLines.join(' '), contains('6:00 h'));
    expect((await PdfReportService().build(report)).length, greaterThan(1000));
  });

  test(
    'Version 2 übernimmt das bisherige Profil einmal für abgeschlossene und laufende Schichten',
    () async {
      final dir = await Directory.systemTemp.createTemp('stempeltakt_v2');
      addTearDown(() => dir.delete(recursive: true));
      final file = File('${dir.path}/migration.sqlite');
      final old = AppDatabase(NativeDatabase(file));
      await DriftSettingsActions(old).saveProfile(chf, 27.50);
      final actions = ShiftActions(old, clock: () => start);
      await actions.startPunch(ShiftCategory.regular);
      await actions.addShift(
        start: start,
        end: start.add(const Duration(hours: 2)),
        category: ShiftCategory.overtime,
        source: ShiftSource.manual,
      );
      // Vor Version 3 fehlten beide Konditionen und der Überstundenanteil.
      await old.customStatement('ALTER TABLE shift_rows DROP COLUMN company');
      await old.customStatement('ALTER TABLE active_punch_rows DROP COLUMN company');
      await old.customStatement('ALTER TABLE active_punch_rows DROP COLUMN pay_json');
      await old.customStatement('ALTER TABLE shift_rows DROP COLUMN pay_json');
      await old.customStatement('ALTER TABLE shift_rows DROP COLUMN overtime_minutes');
      // Die simulierte Altversion besaß noch keine Teamtabellen.
      for (final table in [
        'shift_change_rows',
        'team_break_rows',
        'team_shift_rows',
        'employee_rate_rows',
        'employee_rows',
        'business_rows',
      ]) {
        await old.customStatement('DROP TABLE $table');
      }
      for (final sql in [
        'ALTER TABLE shift_rows DROP COLUMN break_seconds',
        'ALTER TABLE active_punch_rows DROP COLUMN break_seconds',
        'ALTER TABLE active_punch_rows DROP COLUMN paused_at',
      ]) {
        await old.customStatement(sql);
      }
      await old.customStatement('PRAGMA user_version = 2');
      await old.close();

      final db = AppDatabase(NativeDatabase(file));
      addTearDown(db.close);
      await DriftSettingsActions(db).saveProfile(usd, 12);
      final previous = (await db.watchShifts().first).single;
      expect(previous.pay, (rate: 27.5, currency: AppCurrency.chf, type: RateType.gross));
      expect(previous.recordedOvertime, 120);
      expect((await db.watchActivePunch().first)!.pay, previous.pay);
    },
  );

  test('Zwei Stundensätze in einer Währung, separate Summen für Brutto und Netto', () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final settings = DriftSettingsActions(db);
    for (final i in [0, 1, 2]) {
      await settings.saveProfile(i == 2 ? chf.copyWith(rateType: RateType.net) : chf, 15.0 + i);
      await ShiftActions(db, clock: () => start.add(Duration(days: i))).addShift(
        start: start,
        end: start.add(const Duration(hours: 2)),
        category: ShiftCategory.regular,
        source: ShiftSource.manual,
      );
    }
    final summary = summarizeShifts(await db.watchShifts().first, const RoundingSettings());
    expect(summary.earningsByGroup.values, unorderedEquals([62, 34]));
  });

  test('Teilweise Überstunden auf Deutsch, Englisch und über Mitternacht', () {
    for (final language in AppLanguage.values) {
      final result = parseVoiceCommand(AppStrings.of(language).voiceExample, now: start);
      expect(result.overtimeMinutes, 120);
      expect(result.category, ShiftCategory.regular);
    }
    final spoken = parseVoiceCommand(
      'Nachtschicht von 22 bis 6 Uhr, 2 Std. von denen sind Überstd.',
      now: start,
    );
    expect(spoken.category, ShiftCategory.night);
    expect(spoken.overtimeMinutes, 120);
    expect(parseVoiceCommand('8 bis 16 davon 90 Minuten Überstunden').overtimeMinutes, 90);
    expect(parseVoiceCommand('8 bis 16 davon 1,5 Stunden Überstunden').overtimeMinutes, 90);
    expect(parseVoiceCommand('8 bis 9 davon 2 Überstunden').error, VoiceParseError.invalidOvertime);
    expect(parseVoiceCommand('Überstunden von 17 bis 19').overtimeMinutes, 120);
    expect(parseOvertime('1:30', 120), 90);
    expect(parseOvertime('1:60', 120), isNull);
    expect(parseOvertime('3', 120), isNull);
  });
}
