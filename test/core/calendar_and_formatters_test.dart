import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/calendar_grid.dart';
import 'package:stempeltakt/core/formatters.dart';
import 'package:stempeltakt/core/models.dart';

void main() {
  group('buildMonthGrid', () {
    test(
      'Mai 2026 beginnt an einem Freitag (4 Leerfelder) und hat 31 Tage',
      () {
        final cells = buildMonthGrid(2026, 5);
        expect(cells.where((c) => c.day == null).length, equals(4));
        expect(cells.where((c) => c.day != null).length, equals(31));
        expect(cells[4].day, equals(DateTime(2026, 5, 1)));
      },
    );
    test('Dezember 2026 beginnt an einem Dienstag (1 Leerfeld)', () {
      expect(
        buildMonthGrid(2026, 12).where((c) => c.day == null).length,
        equals(1),
      );
    });
    test('Februar im Schaltjahr hat 29 Tage', () {
      expect(
        buildMonthGrid(2028, 2).where((c) => c.day != null).length,
        equals(29),
      );
    });
    test('Montag als Wochenbeginn: Monat ab Montag hat keine Leerfelder', () {
      expect(
        buildMonthGrid(2026, 6).where((c) => c.day == null).length,
        equals(0),
      ); // 1.6.2026 = Montag
    });
  });

  group('workedDateSet', () {
    test('liefert eindeutige Tage', () {
      ShiftEntry s(String id, DateTime d) => ShiftEntry(
            pay: const AppSettings().pay,
            id: id,
            start: d,
            end: d.add(const Duration(hours: 1)),
            category: ShiftCategory.regular,
            source: ShiftSource.manual,
            createdAt: d,
          );
      final set = workedDateSet([
        s('a', DateTime(2026, 5, 1, 9)),
        s('b', DateTime(2026, 5, 1, 14)),
        s('c', DateTime(2026, 5, 2, 9)),
      ]);
      expect(set.length, equals(2));
      expect(set.contains('2026-05-01'), isTrue);
    });
  });

  group('Formatter', () {
    test('Währung DE/EN', () {
      expect(formatCurrency(1234.5, AppLanguage.de), equals('1.234,50 €'));
      expect(formatCurrency(1234.5, AppLanguage.en), equals('€1,234.50'));
      expect(formatCurrency(7.5, AppLanguage.de), equals('7,50 €'));
      expect(formatCurrency(0, AppLanguage.en), equals('€0.00'));
    });
    test('Stunden DE/EN', () {
      expect(formatHoursDecimal(1.5, AppLanguage.de), equals('1,50 h'));
      expect(formatHoursDecimal(1.5, AppLanguage.en), equals('1.50 h'));
    });
    test(
      'Minuten als Uhr',
      () => expect(formatMinutesAsClock(65), equals('1:05 h')),
    );
    test(
      'Uhrzeit',
      () => expect(formatTimeHm(DateTime(2026, 1, 1, 9, 5)), equals('09:05')),
    );
    test('Eingabe parsen', () {
      expect(parseLocalizedDecimal('15,5'), equals(15.5));
      expect(parseLocalizedDecimal('15.50'), equals(15.5));
      expect(parseLocalizedDecimal('1.234,56'), equals(1234.56));
      expect(parseLocalizedDecimal('1,234.56'), equals(1234.56));
      expect(parseLocalizedDecimal(' 12 € '), equals(12));
      expect(parseLocalizedDecimal('abc'), isNull);
      expect(parseLocalizedDecimal(''), isNull);
    });
  });
}
