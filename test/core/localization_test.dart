import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/core/voice_parser.dart';
import 'package:stempeltakt/l10n/app_strings.dart';

/// Die Vollständigkeit aller Getter erzwingt der Compiler (abstrakte Klasse).
/// Diese Tests prüfen zusätzlich Inhalte: nichts leer, Enums abgedeckt, Sprachen verschieden.
void main() {
  final de = AppStrings.of(AppLanguage.de);
  final en = AppStrings.of(AppLanguage.en);
  final both = [de, en];

  test('AppStrings.of liefert die passende Sprache', () {
    expect(de.language, equals(AppLanguage.de));
    expect(en.language, equals(AppLanguage.en));
  });

  test('Enum-Beschriftungen sind nie leer und unterscheiden sich zwischen DE und EN', () {
    // Die Schleifen prüfen auch neu hinzugefügte Enum-Werte, ohne eine zweite
    // Liste der Kategorien und Optionen im Test zu pflegen.
    for (final c in ShiftCategory.values) {
      expect(de.categoryLabel(c).isNotEmpty, isTrue);
      expect(en.categoryLabel(c).isNotEmpty, isTrue);
    }
    for (final k in PeriodKind.values) {
      expect(de.periodKindLabel(k).isNotEmpty && en.periodKindLabel(k).isNotEmpty, isTrue);
    }
    for (final m in RoundingMode.values) {
      expect(de.roundingModeLabel(m) == en.roundingModeLabel(m), isFalse);
      expect(de.roundingModeDescription(m) == en.roundingModeDescription(m), isFalse);
    }
    for (final s in ShiftSource.values) {
      expect(de.sourceLabel(s).isNotEmpty && en.sourceLabel(s).isNotEmpty, isTrue);
    }
  });

  test('Jeder Tour-Schritt hat Titel und Text in beiden Sprachen', () {
    for (final step in TourStep.values) {
      for (final s in both) {
        expect(s.tourTitle(step).isNotEmpty, isTrue);
        expect(s.tourBody(step).length > 20, isTrue);
      }
      expect(de.tourTitle(step) == en.tourTitle(step), isFalse);
    }
  });

  test('Rechtstexte sind vollständig und gleich strukturiert', () {
    for (final lang in AppLanguage.values) {
      final s = AppStrings.of(lang);
      expect(s.privacyParagraphs, hasLength(de.privacyParagraphs.length));
      expect(s.agbParagraphs, hasLength(de.agbParagraphs.length));
      expect(s.storeParagraphs, hasLength(de.storeParagraphs.length));
      for (final document in [s.privacyParagraphs, s.agbParagraphs, s.storeParagraphs]) {
        expect(document.join('\n'), contains(legalContact));
        for (final section in document) {
          final parts = section.split('\n');
          expect(parts.first.trim(), isNotEmpty);
          expect(parts.skip(1).join().trim(), isNotEmpty);
        }
      }
    }
  });

  test('Kernbeschriftungen unterscheiden sich zwischen DE und EN', () {
    expect(de.navSettings == en.navSettings, isFalse);
    expect(de.punchStart == en.punchStart, isFalse);
    expect(de.consentContinue == en.consentContinue, isFalse);
    expect(de.exportPdf == en.exportPdf, isFalse);
    expect(de.replayTour == en.replayTour, isFalse);
    expect(de.legalTabPrivacy == en.legalTabPrivacy, isFalse);
  });

  test('Datums- und Wochentagsformat', () {
    final d = DateTime(2026, 5, 12); // Dienstag
    expect(de.formatDate(d), equals('Di, 12.05.2026'));
    expect(en.formatDate(d), equals('Tue, 12 May 2026'));
    expect(de.weekdayShort(1), equals('Mo'));
    expect(en.weekdayShort(7), equals('Sun'));
    expect(de.monthYear(d), equals('Mai 2026'));
    expect(en.monthYear(d), equals('May 2026'));
  });

  test('Plural-Texte', () {
    expect(de.shiftsCount(1), equals('1 Schicht'));
    expect(de.shiftsCount(3), equals('3 Schichten'));
    expect(en.shiftsCount(1), equals('1 shift'));
    expect(en.shiftsCount(3), equals('3 shifts'));
  });

  test('Zeitraum-Beschriftung', () {
    final a = DateTime(2026, 5, 1);
    final b = DateTime(2026, 5, 12);
    expect(de.periodLabel(PeriodKind.range, b, b, a), equals('Fr, 01.05.2026 bis Di, 12.05.2026'));
    expect(en.periodLabel(PeriodKind.year, a, a, a), equals('2026'));
  });

  test('Sprachsteuerungs-Fehlermeldungen sind in beiden Sprachen vorhanden', () {
    for (final e in VoiceParseError.values) {
      expect(de.voiceError(e).isNotEmpty, isTrue);
      expect(en.voiceError(e).isNotEmpty, isTrue);
      expect(de.voiceError(e) == en.voiceError(e), isFalse);
    }
  });

  test('Rundungs-Erklärung wird lokalisiert', () {
    const calc = ShiftCalculation(
      rawMinutes: 75,
      roundedMinutes: 90,
      hourlyRate: 15,
      earnings: 22.5,
      outcome: RoundingOutcome.thresholdUp,
      intervalMinutes: 30,
      thresholdMinutes: 15,
    );
    expect(de.roundingOutcomeText(calc), contains('aufgerundet'));
    expect(en.roundingOutcomeText(calc), contains('Rounded up'));
  });
}
