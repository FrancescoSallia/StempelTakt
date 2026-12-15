import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/core/report_builder.dart';
import 'package:stempeltakt/l10n/app_strings.dart';

ShiftEntry _s(String id, DateTime start, DateTime end) => ShiftEntry(
      pay: const AppSettings().pay,
      id: id,
      start: start,
      end: end,
      category: ShiftCategory.early,
      source: ShiftSource.punch,
      createdAt: start,
    );

void main() {
  final shifts = [
    _s('b', DateTime(2026, 5, 12, 13), DateTime(2026, 5, 12, 13, 30)),
    _s('a', DateTime(2026, 5, 11, 9), DateTime(2026, 5, 11, 17, 18)),
  ];
  const settings = AppSettings();
  final generated = DateTime(2026, 5, 20, 8, 15);

  test('Deutscher Bericht: Kopf, Zeilen chronologisch, Summe', () {
    final r = buildReport(
      s: AppStrings.of(AppLanguage.de),
      lang: AppLanguage.de,
      periodLabel: 'Mai 2026',
      shifts: shifts,
      settings: settings,
      generatedAt: generated,
    );
    expect(r.title.contains('Verdienstbericht'), isTrue);
    expect(r.rows.length, equals(2));
    expect(
      r.rows.first.first.contains('11.05.2026'),
      isTrue,
    ); // aufsteigend sortiert
    expect(r.rows.first[2], equals('Frühschicht'));
    expect(r.rows.first[3], equals('8,50 h')); // 498 Min -> 510 Min
    expect(r.rows.first[4], equals('127,50 €'));
    expect(r.totalLine, equals('Gesamtverdienst: 135,00 €'));
    expect(r.fileName, equals('StempelTakt_Bericht_2026-05-20.pdf'));
  });

  test('Englischer Bericht', () {
    final r = buildReport(
      s: AppStrings.of(AppLanguage.en),
      lang: AppLanguage.en,
      periodLabel: 'May 2026',
      shifts: shifts,
      settings: settings,
      generatedAt: generated,
    );
    expect(r.rows.first[2], equals('Early shift'));
    expect(r.rows.first[4], equals('€127.50'));
    expect(r.totalLine, equals('Total earnings: €135.00'));
    expect(r.fileName, equals('StempelTakt_Report_2026-05-20.pdf'));
  });

  test('Leerer Zeitraum', () {
    final r = buildReport(
      s: AppStrings.of(AppLanguage.de),
      lang: AppLanguage.de,
      periodLabel: 'x',
      shifts: const [],
      settings: settings,
      generatedAt: generated,
    );
    expect(r.rows, isEmpty);
    expect(r.totalLine, equals('Gesamtverdienst: 0,00 €'));
  });
}
