import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/core/voice_parser.dart';
import 'package:stempeltakt/l10n/app_strings.dart';

// Referenzdatum: Montag, 14.12.2026, 10:00 Uhr
final _now = DateTime(2026, 12, 14, 10);

void main() {
  group('Deutsch', () {
    test('Beispielsatz aus der Aufgabenstellung', () {
      final r = parseVoiceCommand(
        'Bitte trage mich für diesen Tag von 09:00 bis 17:00 Uhr ein',
        now: _now,
      );
      expect(r.success, isTrue);
      expect(r.date, equals(DateTime(2026, 12, 14)));
      expect(r.dateKind, equals(VoiceDateKind.today));
      expect(r.startHm, equals('09:00'));
      expect(r.endHm, equals('17:00'));
      expect(r.category, equals(ShiftCategory.regular));
    });
    test('gestern, Spätschicht, Minuten', () {
      final r = parseVoiceCommand(
        'Gestern von 8:30 bis 16:15 Spätschicht',
        now: _now,
      );
      expect(r.date, equals(DateTime(2026, 12, 13)));
      expect(r.startHm, equals('08:30'));
      expect(r.endHm, equals('16:15'));
      expect(r.category, equals(ShiftCategory.late));
    });
    test('vorgestern', () {
      final r = parseVoiceCommand('vorgestern von 10 bis 14 Uhr', now: _now);
      expect(r.date, equals(DateTime(2026, 12, 12)));
      expect(r.dateKind, equals(VoiceDateKind.dayBeforeYesterday));
    });
    test('explizites Datum mit Jahr', () {
      final r = parseVoiceCommand(
        'Am 12.05.2026 von 10 bis 14:30 eintragen',
        now: _now,
      );
      expect(r.success, isTrue);
      expect(r.date, equals(DateTime(2026, 5, 12)));
      expect(r.dateKind, equals(VoiceDateKind.explicit));
      expect(r.startHm, equals('10:00'));
      expect(r.endHm, equals('14:30'));
    });
    test('explizites Datum ohne Jahr nimmt das aktuelle Jahr', () {
      final r = parseVoiceCommand('am 3.7. von 9 bis 17 Uhr', now: _now);
      expect(r.date, equals(DateTime(2026, 7, 3)));
    });
    test('Uhr-Schreibweise: "9 Uhr 30 bis 17 Uhr 15"', () {
      final r = parseVoiceCommand('von 9 Uhr 30 bis 17 Uhr 15', now: _now);
      expect(r.startHm, equals('09:30'));
      expect(r.endHm, equals('17:15'));
    });
    test('Punkt als Trenner: "9.30 bis 17.45"', () {
      final r = parseVoiceCommand('von 9.30 bis 17.45', now: _now);
      expect(r.startHm, equals('09:30'));
      expect(r.endHm, equals('17:45'));
    });
    test('Bindestrich: "09:00-17:00"', () {
      expect(
        parseVoiceCommand('09:00-17:00', now: _now).endHm,
        equals('17:00'),
      );
    });
    test('"Guten Morgen" ist kein Datum', () {
      final r = parseVoiceCommand(
        'Guten Morgen, trage mich von 8 bis 16 Uhr ein',
        now: _now,
      );
      expect(r.dateKind, equals(VoiceDateKind.today));
    });
    test('"morgen" = Folgetag', () {
      final r = parseVoiceCommand('morgen von 8 bis 16 Uhr', now: _now);
      expect(r.date, equals(DateTime(2026, 12, 15)));
    });
    test('Nachtschicht 22 bis 6 Uhr endet am Folgetag', () {
      final r = parseVoiceCommand('Nachtschicht von 22 bis 6 Uhr', now: _now);
      expect(r.category, equals(ShiftCategory.night));
      expect(r.start, equals(DateTime(2026, 12, 14, 22)));
      expect(r.end, equals(DateTime(2026, 12, 15, 6)));
    });
    test('Kategorien', () {
      expect(
        parseVoiceCommand('Frühschicht von 6 bis 14', now: _now).category,
        equals(ShiftCategory.early),
      );
      expect(
        parseVoiceCommand('Überstunden von 17 bis 19', now: _now).category,
        equals(ShiftCategory.overtime),
      );
      expect(
        parseVoiceCommand('Projekt von 9 bis 12', now: _now).category,
        equals(ShiftCategory.project),
      );
    });
    test('Monatsüberlauf bei "gestern" am 1. des Monats', () {
      final r = parseVoiceCommand(
        'gestern von 9 bis 17',
        now: DateTime(2026, 3, 1, 8),
      );
      expect(r.date, equals(DateTime(2026, 2, 28)));
    });
  });

  group('English', () {
    test('9am to 5pm yesterday', () {
      final r = parseVoiceCommand(
        'Log me in from 9am to 5pm yesterday',
        now: _now,
      );
      expect(r.success, isTrue);
      expect(r.date, equals(DateTime(2026, 12, 13)));
      expect(r.startHm, equals('09:00'));
      expect(r.endHm, equals('17:00'));
    });
    test('"9 to 5" wird als 09:00-17:00 gelesen', () {
      final r = parseVoiceCommand('from 9 to 5', now: _now);
      expect(r.startHm, equals('09:00'));
      expect(r.endHm, equals('17:00'));
    });
    test('"9 am to 5" übernimmt pm für die Endzeit', () {
      expect(
        parseVoiceCommand('from 9 am to 5', now: _now).endHm,
        equals('17:00'),
      );
    });
    test('12 am / 12 pm', () {
      final r = parseVoiceCommand('from 12am to 12pm', now: _now);
      expect(r.startHm, equals('00:00'));
      expect(r.endHm, equals('12:00'));
    });
    test('9:30 am until 5:15 pm', () {
      final r = parseVoiceCommand('9:30 am until 5:15 pm', now: _now);
      expect(r.startHm, equals('09:30'));
      expect(r.endHm, equals('17:15'));
    });
    test('tomorrow, early shift, day before yesterday', () {
      expect(
        parseVoiceCommand('tomorrow 6 to 14 early shift', now: _now).category,
        equals(ShiftCategory.early),
      );
      expect(
        parseVoiceCommand('tomorrow 6 to 14', now: _now).dateKind,
        equals(VoiceDateKind.tomorrow),
      );
      expect(
        parseVoiceCommand('day before yesterday 9 to 17', now: _now).dateKind,
        equals(VoiceDateKind.dayBeforeYesterday),
      );
    });
    test('overtime / night / project / late', () {
      expect(
        parseVoiceCommand('overtime 17:00 to 19:00', now: _now).category,
        equals(ShiftCategory.overtime),
      );
      expect(
        parseVoiceCommand('night 22:00 to 06:00', now: _now).category,
        equals(ShiftCategory.night),
      );
      expect(
        parseVoiceCommand('project 9:00 to 12:00', now: _now).category,
        equals(ShiftCategory.project),
      );
      expect(
        parseVoiceCommand('late shift 14:00 to 22:00', now: _now).category,
        equals(ShiftCategory.late),
      );
    });
  });

  group('Fehlerfälle (Fallback)', () {
    test('leer', () {
      final r = parseVoiceCommand('   ', now: _now);
      expect(r.success, isFalse);
      expect(r.error, equals(VoiceParseError.emptyInput));
    });
    test('keine Zeitspanne', () {
      final r = parseVoiceCommand('trage mich bitte ein', now: _now);
      expect(r.error, equals(VoiceParseError.noTimeRange));
    });
    test('ungültige Uhrzeit 25:00', () {
      expect(
        parseVoiceCommand('von 25:00 bis 17:00', now: _now).error,
        equals(VoiceParseError.invalidTime),
      );
    });
    test('ungültige Minuten', () {
      expect(
        parseVoiceCommand('von 9:75 bis 17:00', now: _now).error,
        equals(VoiceParseError.invalidTime),
      );
    });
    test('identische Zeiten', () {
      expect(
        parseVoiceCommand('von 09:00 bis 09:00', now: _now).error,
        equals(VoiceParseError.identicalTimes),
      );
    });
    test('ungültiges Datum 31.02. wird ignoriert (Standard heute)', () {
      final r = parseVoiceCommand('am 31.02.2026 von 9 bis 17', now: _now);
      expect(r.success, isTrue);
      expect(r.dateKind, equals(VoiceDateKind.today));
    });
    test('Fehlerfall liefert trotzdem ein Datum für die manuelle Eingabe', () {
      final r = parseVoiceCommand('gestern irgendwas', now: _now);
      expect(r.success, isFalse);
      expect(r.date, equals(DateTime(2026, 12, 13)));
    });
  });

  group('Beispielsätze der App-Sprachen sind selbst gültig', () {
    for (final lang in AppLanguage.values) {
      test(lang.code, () {
        final example = AppStrings.of(lang).voiceExample;
        final r = parseVoiceCommand(example, now: _now);
        expect(r.success, isTrue);
        expect(r.startHm, equals('09:00'));
        expect(r.endHm, equals('17:00'));
      });
    }
  });
}
