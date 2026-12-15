import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/core/time_calculator.dart';

ShiftEntry _shift(String id, DateTime start, DateTime end) => ShiftEntry(
      pay: const AppSettings().pay,
      id: id,
      start: start,
      end: end,
      category: ShiftCategory.regular,
      source: ShiftSource.manual,
      createdAt: start,
    );

void main() {
  const threshold30 = RoundingSettings(
    mode: RoundingMode.threshold,
    intervalMinutes: 30,
    thresholdMinutes: 15,
  );

  group('roundWorkedMinutes', () {
    test(
      'Schwellenwert: Rest 15 bei Schwelle 15 wird aufgerundet (75 -> 90)',
      () {
        expect(roundWorkedMinutes(75, threshold30).minutes, equals(90));
        expect(
          roundWorkedMinutes(75, threshold30).outcome,
          equals(RoundingOutcome.thresholdUp),
        );
      },
    );
    test('Schwellenwert: Rest unter Schwelle wird abgerundet (74 -> 60)', () {
      expect(roundWorkedMinutes(74, threshold30).minutes, equals(60));
      expect(
        roundWorkedMinutes(74, threshold30).outcome,
        equals(RoundingOutcome.thresholdDown),
      );
    });
    test('Schwellenwert bei 60-Minuten-Takt (Schwelle 30)', () {
      const r = RoundingSettings(
        mode: RoundingMode.threshold,
        intervalMinutes: 60,
        thresholdMinutes: 30,
      );
      expect(roundWorkedMinutes(89, r).minutes, equals(60));
      expect(roundWorkedMinutes(90, r).minutes, equals(120));
    });
    test('Modus up/down/none', () {
      const up = RoundingSettings(mode: RoundingMode.up, intervalMinutes: 30);
      const down = RoundingSettings(
        mode: RoundingMode.down,
        intervalMinutes: 30,
      );
      const none = RoundingSettings(mode: RoundingMode.none);
      expect(roundWorkedMinutes(61, up).minutes, equals(90));
      expect(roundWorkedMinutes(60, up).minutes, equals(60));
      expect(roundWorkedMinutes(89, down).minutes, equals(60));
      expect(roundWorkedMinutes(61, none).minutes, equals(61));
    });
    test('0 und negative Minuten ergeben 0', () {
      expect(roundWorkedMinutes(0, threshold30).minutes, equals(0));
      expect(roundWorkedMinutes(-5, threshold30).minutes, equals(0));
    });
    test('Schwellenwert wird auf das Intervall begrenzt', () {
      const r = RoundingSettings(
        mode: RoundingMode.threshold,
        intervalMinutes: 30,
        thresholdMinutes: 99,
      );
      expect(roundWorkedMinutes(29, r).minutes, equals(0));
      expect(roundWorkedMinutes(59, r).minutes, equals(30));
    });
  });

  group('Verdienst', () {
    test('15,00 EUR/h x 0,5 h = 7,50 EUR', () {
      final calc = calculateShift(
        DateTime(2026, 5, 12, 13),
        DateTime(2026, 5, 12, 13, 30),
        15,
        threshold30,
      );
      expect(calc.roundedMinutes, equals(30));
      expect(calc.earnings, equals(7.5));
    });
    test('77 Minuten -> 90 Minuten -> 22,50 EUR', () {
      final calc = calculateShift(
        DateTime(2026, 5, 12, 8),
        DateTime(2026, 5, 12, 9, 17),
        15,
        threshold30,
      );
      expect(calc.rawMinutes, equals(77));
      expect(calc.roundedMinutes, equals(90));
      expect(calc.earnings, equals(22.5));
    });
    test('Cent-genaue Berechnung ohne Gleitkomma-Fehler', () {
      expect(
        earningsInMinorUnits(20, 14.99),
        equals(500),
      ); // 14,99 * 20/60 = 4,9967 -> 5,00
      expect(earningsInMinorUnits(60, 12.35), equals(1235));
    });
    test('Ende vor Start ergibt 0', () {
      final calc = calculateShift(
        DateTime(2026, 5, 12, 10),
        DateTime(2026, 5, 12, 9),
        15,
        threshold30,
      );
      expect(calc.rawMinutes, equals(0));
      expect(calc.earnings, equals(0));
    });
    test('negativer Stundensatz wird auf 0 begrenzt', () {
      final calc = calculateShift(
        DateTime(2026, 5, 12, 8),
        DateTime(2026, 5, 12, 9),
        -5,
        threshold30,
      );
      expect(calc.earnings, equals(0));
    });
  });

  group('summarizeShifts', () {
    test('summiert Rohzeit, gerundete Zeit und Verdienst', () {
      final shifts = [
        _shift(
          'a',
          DateTime(2026, 5, 11, 9),
          DateTime(2026, 5, 11, 17, 18),
        ), // 498 -> 510
        _shift(
          'b',
          DateTime(2026, 5, 12, 13),
          DateTime(2026, 5, 12, 13, 30),
        ), // 30
      ];
      final s = summarizeShifts(shifts, threshold30);
      expect(s.shiftCount, equals(2));
      expect(s.totalRawMinutes, equals(528));
      expect(s.totalRoundedMinutes, equals(540));
      expect(s.earningsByGroup.values.single, equals(135));
    });
    test('leere Liste', () {
      expect(summarizeShifts([], threshold30).earningsByGroup, isEmpty);
    });
  });

  group('filterShiftsByPeriod', () {
    final shifts = [
      _shift('1', DateTime(2025, 12, 31, 9), DateTime(2025, 12, 31, 10)),
      _shift('2', DateTime(2026, 5, 1, 9), DateTime(2026, 5, 1, 10)),
      _shift('3', DateTime(2026, 5, 12, 9), DateTime(2026, 5, 12, 10)),
      _shift('4', DateTime(2026, 5, 31, 9), DateTime(2026, 5, 31, 10)),
      _shift('5', DateTime(2026, 6, 1, 9), DateTime(2026, 6, 1, 10)),
    ];
    final anchor = DateTime(2026, 5, 12);
    List<String> ids(List<ShiftEntry> l) => l.map((e) => e.id).toList();

    test(
      'Tag',
      () => expect(
        ids(filterShiftsByPeriod(shifts, kind: PeriodKind.day, anchor: anchor)),
        equals(['3']),
      ),
    );
    test(
      'Monat (neueste zuerst)',
      () => expect(
        ids(
          filterShiftsByPeriod(shifts, kind: PeriodKind.month, anchor: anchor),
        ),
        equals(['4', '3', '2']),
      ),
    );
    test(
      'Jahr',
      () => expect(
        ids(
          filterShiftsByPeriod(shifts, kind: PeriodKind.year, anchor: anchor),
        ),
        equals(['5', '4', '3', '2']),
      ),
    );
    test('Bereich inklusive Grenzen', () {
      final r = filterShiftsByPeriod(
        shifts,
        kind: PeriodKind.range,
        anchor: anchor,
        rangeStart: DateTime(2026, 5, 1),
        rangeEnd: DateTime(2026, 5, 12),
      );
      expect(ids(r), equals(['3', '2']));
    });
    test('Bereich mit vertauschten Grenzen', () {
      final r = filterShiftsByPeriod(
        shifts,
        kind: PeriodKind.range,
        anchor: anchor,
        rangeStart: DateTime(2026, 5, 12),
        rangeEnd: DateTime(2026, 5, 1),
      );
      expect(ids(r), equals(['3', '2']));
    });
  });

  group('resolveShiftEnd', () {
    test('Endzeit nach Start: gleicher Tag', () {
      final end = resolveShiftEnd(DateTime(2026, 5, 12, 9), 17, 0);
      expect(end, equals(DateTime(2026, 5, 12, 17)));
    });
    test('Nachtschicht 22:00 -> 06:00 endet am Folgetag', () {
      final end = resolveShiftEnd(DateTime(2026, 5, 12, 22), 6, 0);
      expect(end, equals(DateTime(2026, 5, 13, 6)));
    });
    test('Monatswechsel', () {
      final end = resolveShiftEnd(DateTime(2026, 5, 31, 22), 6, 0);
      expect(end, equals(DateTime(2026, 6, 1, 6)));
    });
  });

  group('RoundingSettings', () {
    test('copyWith begrenzt den Schwellenwert auf das neue Intervall', () {
      final r = const RoundingSettings(
        intervalMinutes: 60,
        thresholdMinutes: 45,
      ).copyWith(intervalMinutes: 15);
      expect(r.thresholdMinutes, equals(15));
    });
  });
}
