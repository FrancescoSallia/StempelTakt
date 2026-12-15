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
  const profile = WorkProfile(
      name: 'Anna Beispiel',
      companies: ['Nord', 'Nord Logistik', 'Café Hafen'],
      rateType: RateType.gross);
  test('Sprache erkennt den vollständigen Namen und lässt Mehrdeutigkeiten offen', () {
    final result = parseVoiceCommand(
        'Heute bei nord logistik von 8 bis 18 Uhr davon zwei Stunden Überstunden',
        profile: profile);
    expect(result.company, 'Nord Logistik');
    expect(result.overtimeMinutes, 120);
    expect(parseVoiceCommand('At Café Hafen from 9 am to 5 pm', profile: profile).company,
        'Café Hafen');
    for (final name in ['Nordlicht', 'Nord und Café Hafen', '']) {
      expect(parseVoiceCommand('Bei $name von 8 bis 16 Uhr', profile: profile).company, isEmpty);
    }
  });

  test('Getrennte Berichte bei zwei Jobs am selben Tag und nach Entfernen aus dem Profil',
      () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final settings = DriftSettingsActions(db);
    await settings.saveProfile(profile, 20);
    expect((await db.loadSettings()).profile.companies, profile.companies);
    final start = DateTime(2026, 12, 14, 8);
    await ShiftActions(db, clock: () => start)
        .startPunch(ShiftCategory.early, company: 'Café Hafen');
    await settings.saveProfile(profile.copyWith(companies: ['Nord']), 20);
    final actions = ShiftActions(db, clock: () => DateTime(2026, 12, 14, 12));
    final saved = await actions.stopPunch((await db.watchActivePunch().first)!);
    await actions.updateShift(saved.copyWith(note: 'Vorbereitung für die Weihnachtsfeier.'));
    await actions.addShift(
        start: saved.end,
        end: DateTime(2026, 12, 14, 16),
        category: ShiftCategory.regular,
        source: ShiftSource.voice,
        company: 'Nord',
        note: 'Interne Notiz');
    for (final day in [15, 16, 18, 20]) {
      await actions.addShift(
          start: DateTime(2026, 12, day, 9),
          end: DateTime(2026, 12, day, day == 18 ? 19 : 17),
          category: ShiftCategory.regular,
          source: ShiftSource.manual,
          company: 'Café Hafen',
          overtimeMinutes: day == 18 ? 120 : 0,
          note: day == 20 ? 'Wegen einer Veranstaltung am Ruhetag geöffnet.' : '');
    }
    final all = await db.watchShifts().first;
    final current = await db.loadSettings();
    ReportData report(String? company) => buildReport(
        s: AppStrings.of(AppLanguage.de),
        lang: AppLanguage.de,
        periodLabel: '14.12.2026 - 20.12.2026',
        shifts: filterShiftsByPeriod(all, kind: PeriodKind.week, anchor: start, company: company),
        selectedCompany: company,
        settings: current,
        generatedAt: DateTime(2026, 12, 21, 9));
    final cafe = report('Café Hafen');
    expect(cafe.metaLines, contains('Unternehmen: Café Hafen'));
    expect(cafe.rows.length, 5);
    expect(cafe.rows.toString(), isNot(contains('Interne Notiz')));
    expect(cafe.totalLine, contains('760,00'));
    expect(report('Nord').totalLine, contains('80,00'));
    expect(report('').rows, isEmpty);
    expect(report(null).rows.length, 6);
    expect(report(null).rows.first[2], contains('Café Hafen'));
    expect((await PdfReportService().build(cafe)).length, greaterThan(1000));
  });
}
