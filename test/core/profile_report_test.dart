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
  final day = DateTime(2026, 12, 16);
  final s = AppStrings.of(AppLanguage.de);
  final event = ShiftCategory.custom('Veranstaltung');
  final profile = WorkProfile(
    name: 'Anna Müller',
    currency: AppCurrency.chf,
    categories: [event],
    rateType: RateType.gross,
  );
  const note = 'Wegen Veranstaltung am Ruhetag geöffnet.';
  ShiftEntry shift(int d) => ShiftEntry(
    pay: AppSettings(profile: profile).pay,
    id: '$d',
    start: DateTime(2026, 12, d, 18),
    end: DateTime(2026, 12, d, 22),
    category: event,
    source: ShiftSource.manual,
    createdAt: day,
    note: note,
  );

  test('Montag bis Sonntag einschließlich Wochen- und Jahresgrenzen', () {
    final entries = filterShiftsByPeriod(
      [
        for (final d in [13, 14, 20, 21]) shift(d),
      ],
      kind: PeriodKind.week,
      anchor: day,
    );
    expect(entries.map((x) => x.id), ['20', '14']);
    expect(s.reportPeriod(PeriodKind.week, day, day, day), '14.12.2026 - 20.12.2026');
    expect(
      s.reportPeriod(PeriodKind.week, DateTime(2027, 1, 1), day, day),
      '28.12.2026 - 03.01.2027',
    );
    expect(
      s.reportPeriod(PeriodKind.month, DateTime(2024, 2), day, day),
      '01.02.2024 - 29.02.2024',
    );
    expect(s.reportPeriod(PeriodKind.year, day, day, day), '01.01.2026 - 31.12.2026');
  });

  test('Wochenbericht enthält Name, Kennzeichnung und Notiz an der Schicht', () async {
    final report = buildReport(
      s: s,
      lang: AppLanguage.de,
      periodLabel: s.reportPeriod(PeriodKind.week, day, day, day),
      shifts: [shift(16)],
      settings: AppSettings(profile: profile),
      generatedAt: day,
    );
    expect(report.metaLines.join(' '), contains('Anna Müller'));
    expect(report.metaLines.join(' '), contains('Brutto'));
    expect(report.metaLines.join(' '), contains('14.12.2026 - 20.12.2026'));
    expect(report.metaLines.join(' '), contains('15,00 CHF'));
    expect(report.rows.single[4], '60,00 CHF');
    expect(report.totalLine, contains('60,00 CHF'));
    expect(report.rows.single.last, note);
    expect(report.rows.single[2], 'Veranstaltung');
    final pdf = await PdfReportService().build(report);
    expect(String.fromCharCodes(pdf.take(4)), '%PDF');
  });

  test('Profil, eigene Schichten und Einrichtungsstatus überstehen Änderungen', () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final actions = DriftSettingsActions(db);
    await actions.acceptConsent();
    expect((await db.loadSettings()).profile.setupPending, isTrue);
    await actions.saveProfile(profile, 15.50);
    final saved = await db.loadSettings();
    expect(saved.profile.setupPending, isFalse);
    expect(saved.profile.name, profile.name);
    expect(saved.profile.currency, AppCurrency.chf);
    expect(saved.profile.categories, [event]);
    expect(saved.profile.rateType, RateType.gross);
    expect(saved.hourlyRate, 15.5);
    await db.insertShift(shift(16));
    await db.startPunch(ActivePunch(pay: saved.pay, startedAt: day, category: event));
    await actions.saveProfile(const WorkProfile(), 17);
    expect((await db.watchShifts().first).single.category, event);
    expect((await db.watchActivePunch().first)!.category, event);
  });

  test('Update von Version 1 behält Schichten und Einstellungen', () async {
    final dir = await Directory.systemTemp.createTemp('stempeltakt_test');
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/migration.sqlite');
    final original = AppDatabase(NativeDatabase(file));
    await original.insertShift(shift(16).copyWith(category: ShiftCategory.night));
    await DriftSettingsActions(original).setHourlyRate(23.75);
    // Die später hinzugekommenen Spalten entfernen, um Version 1 nachzustellen.
    await original.customStatement('ALTER TABLE shift_rows DROP COLUMN company');
    await original.customStatement('ALTER TABLE active_punch_rows DROP COLUMN company');
    await original.customStatement('ALTER TABLE active_punch_rows DROP COLUMN pay_json');
    await original.customStatement('ALTER TABLE shift_rows DROP COLUMN pay_json');
    await original.customStatement('ALTER TABLE shift_rows DROP COLUMN overtime_minutes');
    await original.customStatement('ALTER TABLE settings_rows DROP COLUMN profile_json');
    // Die simulierte Altversion besaß noch keine Teamtabellen.
    for (final table in [
      'shift_change_rows',
      'team_break_rows',
      'team_shift_rows',
      'employee_rate_rows',
      'employee_rows',
      'business_rows',
    ]) {
      await original.customStatement('DROP TABLE $table');
    }
    for (final sql in [
      'ALTER TABLE shift_rows DROP COLUMN break_seconds',
      'ALTER TABLE active_punch_rows DROP COLUMN break_seconds',
      'ALTER TABLE active_punch_rows DROP COLUMN paused_at',
    ]) {
      await original.customStatement(sql);
    }
    await original.customStatement('PRAGMA user_version = 1');
    await original.close();
    final migrated = AppDatabase(NativeDatabase(file));
    addTearDown(migrated.close);
    final settings = await migrated.loadSettings();
    expect(settings.hourlyRate, 23.75);
    expect(settings.profile.currency, AppCurrency.eur);
    expect(settings.profile.categories, ShiftCategory.values);
    expect((await migrated.watchShifts().first).single.note, note);
  });

  test('Spracheingabe berücksichtigt eigene und deaktivierte Schichtarten', () {
    final options = WorkProfile(categories: [ShiftCategory.early, event]);
    expect(parseVoiceCommand('Veranstaltung von 9 bis 17', profile: options).category, event);
    expect(parseVoiceCommand('9 bis 17', profile: options).category, ShiftCategory.early);
  });
}
