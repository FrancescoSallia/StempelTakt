/// Zentrale Schnittstelle für ALLE sichtbaren Texte der App.
///
/// Jede Sprache implementiert diese abstrakte Klasse ([StringsDe], [StringsEn], [StringsIt]).
/// Fehlt in einer Sprache ein Text, kompiliert die App nicht – so ist die
/// Übersetzung zu 100 % garantiert. Die Datei ist reines Dart (kein Flutter).
library;

import '../core/models.dart';
import '../core/formatters.dart';
import '../core/time_calculator.dart';
import '../core/voice_parser.dart';
import 'strings_de.dart';
import 'strings_en.dart';
import 'strings_it.dart';

/// Gemeinsame Kontaktdaten für alle Sprachen und alle drei Dokumente.
/// Vor der Veröffentlichung nur hier Anschrift und E-Mail ergänzen.
const legalContact = 'Francesco Sallia\n[ADDRESS]\n[EMAIL]';

abstract class AppStrings {
  const AppStrings();

  factory AppStrings.of(AppLanguage language) => switch (language) {
        AppLanguage.de => const StringsDe(),
        AppLanguage.en => const StringsEn(),
        AppLanguage.it => const StringsIt()
      };

  AppLanguage get language;

  // ── Allgemein ─────────────────────────────────────────────────────────
  String get eraseAll;
  String get eraseWord;
  String get eraseWarning;
  String get erasePrompt;
  String get pickMonth;
  String get sharePdf;
  String get appName => 'StempelTakt';
  String companyExample(String name);
  String get companyLabel;
  String get companyHelp;
  String get addCompany;
  String get removeCompany;
  String get noCompany;
  String get allCompanies;
  String get duplicateCompany;
  String get profileSaveFailed;
  String get setupTitle;
  String get profileTitle;
  String get setupHelp;
  String get profileDetails;
  String get profileName;
  String get profileRate;
  String rateExample(String amount, int digits);
  String get currencyLabel;
  String get currencyHelp;
  String get historyHelp;
  String get sessionHelp;
  String get regularTime;
  String get overtimeLabel;
  String get overtimeInput;
  String get overtimeHelp;
  String get invalidOvertime;

  String payLabel(PayTerms pay) {
    final amount = formatCurrency(pay.rate, language, pay.currency);
    return pay.type == RateType.neutral ? amount : '$amount (${rateTypeLabel(pay.type)})';
  }

  /// Die Reihenfolge folgt der ersten Schicht je Gruppe. Getrennte Zeilen
  /// verhindern, dass unterschiedliche Währungen als Gesamtsumme erscheinen.
  List<String> earningsLines(PeriodSummary summary, AppCurrency fallback) {
    if (summary.earningsByGroup.isEmpty) return [formatCurrency(0, language, fallback)];
    return [
      for (final entry in summary.earningsByGroup.entries)
        payLabel((rate: entry.value, currency: entry.key.currency, type: entry.key.type)),
    ];
  }

  String currencyName(AppCurrency currency);
  String get rateTypeHelp;
  String get categoryTitle;
  String get categoryHelp;
  String get newCategory;
  String get duplicateCategory;
  String get addCategory;
  String get profileEdit;
  String get pdfColNote;

  String get appTagline;
  String get loading;
  String get save;
  String get cancel;
  String get delete;
  String get edit;
  String get close;
  String get next;
  String get back;
  String get skip;
  String get finish;
  String get ok;
  String get today;
  String get errorGeneric;

  // ── Navigation ────────────────────────────────────────────────────────
  String get navPunch;
  String get navCalendar;
  String get navAnalytics;
  String get navSettings;

  // ── Datum & Zeit ──────────────────────────────────────────────────────
  /// [weekday] 1 = Montag … 7 = Sonntag.
  String weekdayShort(int weekday);
  String monthName(int month);
  String formatDate(DateTime date);
  String formatDateTime(DateTime date);
  String monthYear(DateTime date) => '${monthName(date.month)} ${date.year}';

  // ── Enum-Beschriftungen ───────────────────────────────────────────────
  String categoryLabel(ShiftCategory category);
  String sourceLabel(ShiftSource source);
  String periodKindLabel(PeriodKind kind);
  String roundingModeLabel(RoundingMode mode);
  String roundingModeDescription(RoundingMode mode);
  String roundingOutcomeText(ShiftCalculation calc);
  String pdfRoundingDescription(RoundingSettings rounding);
  String shiftsCount(int count);
  String workedDaysInMonth(int count);

  // ── Stempeln ──────────────────────────────────────────────────────────
  String get pause => switch(language){AppLanguage.de=>'Pause',AppLanguage.en=>'Break',AppLanguage.it=>'Pausa'};
  String get resume => switch(language){AppLanguage.de=>'Fortsetzen',AppLanguage.en=>'Resume',AppLanguage.it=>'Riprendi'};
  String get invalidBreak => switch(language){AppLanguage.de=>'Bitte gültige Pausenminuten innerhalb der Schicht angeben.',AppLanguage.en=>'Enter valid break minutes within the shift.',AppLanguage.it=>'Inserisci minuti di pausa validi entro il turno.'};
  String get punchStart;
  String get punchStop;
  String punchRunningSince(String time);
  String get punchIdleHint;
  String get punchRunningHint;
  String get punchTodayTitle;
  String get punchMonthTitle;
  String get punchRecentTitle;
  String get punchNoShifts;
  String get punchCategoryTitle;
  String get punchStartedMessage;
  String punchSavedMessage(String earnings);
  String get rawTime;
  String get roundedTime;
  String get earnings;
  String get addManually;
  String get voiceEntry;

  // ── Schicht-Editor ────────────────────────────────────────────────────
  String get editorAddTitle;
  String get editorEditTitle;
  String get editorDate;
  String get editorStart;
  String get editorEnd;
  String get editorCategory;
  String get editorNote;
  String get editorNextDayHint;
  String get editorIdenticalTimes;
  String get editorPreview;
  String get shiftSavedMessage;
  String get shiftDeletedMessage;
  String get deleteTitle;
  String get deleteBody;

  // ── Kalender ──────────────────────────────────────────────────────────
  String get calendarTitle;
  String get legendWorked;
  String get legendNoPunch;
  String get legendToday;
  String get calendarNoShifts;
  String get calendarAddForDay;
  String get calendarPrevMonth;
  String get calendarNextMonth;

  // ── Auswertung ────────────────────────────────────────────────────────
  String get analyticsTitle;
  String get pickDate;
  String get pickRange;
  String rangeLabel(String from, String to);
  String get exportPdf;
  String get pdfFailedMessage;
  String get analyticsNoShifts;
  String get previousPeriod;
  String get nextPeriod;
  String get analyticsSummaryTitle;

  String rateTypeLabel(RateType type) => switch (type) {
        RateType.neutral => switch (language) {
            AppLanguage.de => 'Ohne Angabe',
            AppLanguage.en => 'Unspecified',
            AppLanguage.it => 'Non specificato'
          },
        RateType.gross => switch (language) {
            AppLanguage.de => 'Brutto',
            AppLanguage.en => 'Gross',
            AppLanguage.it => 'Lordo'
          },
        RateType.net => language != AppLanguage.en ? 'Netto' : 'Net',
      };

  /// Der PDF-Kopf nennt den gewählten Zeitraum unabhängig davon, an welchen
  /// Tagen tatsächlich Schichten vorliegen.
  String reportPeriod(PeriodKind kind, DateTime anchor, DateTime start, DateTime end) {
    final bounds = periodBounds(kind, anchor, start, end);
    String date(DateTime day) => language == AppLanguage.en
        ? toDateIso(day)
        : toDateIso(day).split('-').reversed.join(language == AppLanguage.it ? '/' : '.');
    final first = date(bounds.start), last = date(bounds.end);
    return first == last ? first : '$first - $last';
  }

  String periodLabel(
    PeriodKind kind,
    DateTime anchor,
    DateTime rangeStart,
    DateTime rangeEnd,
  ) {
    switch (kind) {
      case PeriodKind.day:
        return formatDate(anchor);
      case PeriodKind.week:
        return reportPeriod(kind, anchor, rangeStart, rangeEnd);
      case PeriodKind.month:
        return monthYear(anchor);
      case PeriodKind.year:
        return '${anchor.year}';
      case PeriodKind.range:
        // Wie beim Filtern steht das frühere Datum zuerst, auch bei
        // vertauschten Grenzen.
        final a = rangeStart.isBefore(rangeEnd) ? rangeStart : rangeEnd;
        final b = rangeStart.isBefore(rangeEnd) ? rangeEnd : rangeStart;
        return rangeLabel(formatDate(a), formatDate(b));
    }
  }

  // ── PDF-Bericht ───────────────────────────────────────────────────────
  String get pdfTitle;
  String get pdfPeriod;
  String get pdfCreated;
  String get pdfRate;
  String get pdfRounding;
  String get pdfSummary;
  String get pdfShifts;
  String get pdfTotalEarnings;
  String get pdfColDate;
  String get pdfColTime;
  String get pdfColCategory;
  String get pdfColHours;
  String get pdfColEarnings;
  String get pdfEmpty;
  String get pdfFilePrefix;

  // ── Sprachsteuerung ───────────────────────────────────────────────────
  String get voiceTitle;
  String get voiceExample;
  String get voiceIdleHint;
  String get voiceListening;
  String get voiceStartListening;
  String get voiceStopListening;
  String get voiceTypeHint;
  String get voiceInterpret;
  String get voiceHeard;
  String voiceDateLabel(VoiceDateKind kind, DateTime date);
  String voiceRecognized(VoiceParseResult result);
  String voiceError(VoiceParseError error);
  String get voiceUnavailable;
  String get voicePermissionDenied;
  String get voiceEnterManually;
  String get voiceConfirm;
  String get micConsentTitle;
  String get micConsentBody;
  String get micConsentAllow;
  String get micConsentDeny;

  // ── Einstellungen ─────────────────────────────────────────────────────
  String get settingsTitle;
  String get languageSection;
  String get languageHelp;
  String get rateSection;
  String get rateLabel;
  String get rateHelp;
  String get rateInvalid;
  String get roundingHelpText;
  String get roundingSection;
  String get roundingIntervalTitle;
  String intervalOption(int minutes);
  String get thresholdTitle;
  String thresholdValue(int minutes);
  String thresholdHelp(int interval, int threshold);
  String get previewTitle;
  String previewMinutes(int minutes);
  String get complianceSection;
  String get complianceIntro;
  String consentAcceptedOn(String date);
  String get consentAgbItem;
  String get consentPrivacyItem;
  String get consentPermissionsItem;
  String get microphoneToggle;
  String get microphoneToggleHelp;
  String get viewLegal;
  String get revokeConsent;
  String get revokeTitle;
  String get revokeBody;
  String get helpSection;
  String get replayTour;
  String get replayTourHelp;
  String get aboutSection;
  String get versionLabel;

  // ── Pflicht-Zustimmung (Consent) ──────────────────────────────────────
  String get consentTitle;
  String get consentIntro;
  String get consentAgbCheck;
  String get consentPrivacyCheck;
  String get consentPermissionsCheck;
  String get consentRead;
  String get consentContinue;
  String get consentMissingHint;

  // ── Rechtstexte ───────────────────────────────────────────────────────
  String get legalTitle;
  String get legalTabPrivacy;
  String get legalTabAgb;
  String get legalTabStore;
  String get privacyHeading;
  List<String> get privacyParagraphs;
  String get agbHeading;
  List<String> get agbParagraphs;
  String get storeHeading;
  List<String> get storeParagraphs;

  // ── Fokus-Anleitung ───────────────────────────────────────────────────
  String tourTitle(TourStep step);
  String tourBody(TourStep step);
  String get tourNext;
  String get tourBack;
  String get tourSkip;
  String get tourFinish;
  String tourProgress(int index, int total);
}
