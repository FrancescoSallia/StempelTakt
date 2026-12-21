import '../core/formatters.dart';
import '../core/models.dart';
import '../core/voice_parser.dart';
import 'app_strings.dart';

/// Deutsche Texte.
class StringsDe extends AppStrings {
  @override
  String get eraseAll => 'Alle Daten löschen';
  @override
  String get eraseWord => 'LÖSCHEN';
  @override
  String get eraseWarning =>
      'Auch Teamdaten und laufende Teamtimer werden gelöscht. Alle Schichten einschließlich einer laufenden Schicht, Profil, Einstellungen und Einwilligungen werden dauerhaft gelöscht. Die Einrichtung startet neu. Exportierte PDFs bleiben erhalten.';
  @override
  String get erasePrompt => 'Zur Bestätigung LÖSCHEN eingeben';
  @override
  String get pickMonth => 'Monat und Jahr auswählen';
  @override
  String get sharePdf => 'PDF teilen oder speichern';

  @override
  String companyExample(String name) =>
      'Heute bei $name von 9 bis 17 Uhr, davon zwei Stunden Überstunden';
  @override
  String get companyLabel => 'Unternehmen';
  @override
  String get companyHelp =>
      'Optional für mehrere Jobs. Wählen Sie vor jeder Schicht das Unternehmen aus oder nennen Sie es bei der Spracheingabe. Unter Auswertung können Sie pro Unternehmen ein PDF erstellen. Entfernen ändert frühere Schichten nicht.';
  @override
  String get addCompany => 'Unternehmen hinzufügen';
  @override
  String get removeCompany => 'Aus der Auswahl entfernen';
  @override
  String get noCompany => 'Ohne Zuordnung';
  @override
  String get allCompanies => 'Alle Unternehmen';
  @override
  String get duplicateCompany => 'Dieses Unternehmen ist bereits eingetragen.';

  const StringsDe();

  @override
  AppLanguage get language => AppLanguage.de;

  // Allgemein
  @override
  String get profileSaveFailed => 'Speichern fehlgeschlagen. Bitte erneut versuchen.';
  @override
  String get setupTitle => 'Einrichtung';
  @override
  String get profileTitle => 'Arbeitsprofil';
  @override
  String get setupHelp =>
      'Sie können diese Angaben später in den Einstellungen ändern. Tippen Sie im Kalender auf den Monat, um das Jahr zu wechseln. In den Einstellungen können Sie Ihre Daten mit einer Texteingabe löschen.';
  @override
  String get profileDetails => 'Name und Stundensatz';
  @override
  String get profileName => 'Name im PDF (optional)';
  @override
  String get profileRate => 'Stundensatz';
  @override
  String rateExample(String amount, int digits) => 'Für $amount tippen Sie $digits.';
  @override
  String get currencyLabel => 'Währung';
  @override
  String get currencyHelp =>
      'Eine neue Währung gilt nur für neue Einträge. Prüfen Sie den Stundensatz. Es erfolgt keine Umrechnung.';
  @override
  String get historyHelp =>
      'Beim Einstempeln oder Anlegen einer Schicht werden Stundensatz und Währung gespeichert. Spätere Änderungen gelten nur für neue Schichten.';
  @override
  String get sessionHelp =>
      'Nach dem Einstempeln können Sie die App schließen. Die Startzeit bleibt auf dem Gerät gespeichert. Öffnen Sie die App zum Ausstempeln wieder.';
  @override
  String get regularTime => 'Reguläre Zeit';
  @override
  String get overtimeLabel => 'Davon Überstunden';
  @override
  String get overtimeInput => 'Überstunden (z. B. 2 oder 1:30)';
  @override
  String get overtimeHelp =>
      'Überstunden sind Teil der Arbeitszeit und werden einmal zum normalen Satz berechnet. Tragen Sie den Anteil im Schichteditor oder per Sprache ein.';
  @override
  String get invalidOvertime =>
      'Bitte prüfen Sie die Überstunden. Sie dürfen die Schichtdauer nicht überschreiten.';
  @override
  String currencyName(AppCurrency currency) => switch (currency) {
        AppCurrency.eur => 'Euro',
        AppCurrency.chf => 'Schweizer Franken',
        AppCurrency.usd => 'US-Dollar',
        AppCurrency.gbp => 'Britisches Pfund',
        AppCurrency.aed => 'VAE-Dirham',
        AppCurrency.aud => 'Australischer Dollar',
        AppCurrency.brl => 'Brasilianischer Real',
        AppCurrency.cad => 'Kanadischer Dollar',
        AppCurrency.cny => 'Chinesischer Yuan',
        AppCurrency.czk => 'Tschechische Krone',
        AppCurrency.dkk => 'Dänische Krone',
        AppCurrency.huf => 'Ungarischer Forint',
        AppCurrency.inr => 'Indische Rupie',
        AppCurrency.jpy => 'Japanischer Yen',
        AppCurrency.krw => 'Südkoreanischer Won',
        AppCurrency.kwd => 'Kuwait-Dinar',
        AppCurrency.mad => 'Marokkanischer Dirham',
        AppCurrency.mxn => 'Mexikanischer Peso',
        AppCurrency.nok => 'Norwegische Krone',
        AppCurrency.nzd => 'Neuseeländischer Dollar',
        AppCurrency.pln => 'Polnischer Złoty',
        AppCurrency.ron => 'Rumänischer Leu',
        AppCurrency.rsd => 'Serbischer Dinar',
        AppCurrency.sar => 'Saudi-Riyal',
        AppCurrency.sek => 'Schwedische Krone',
        AppCurrency.sgd => 'Singapur-Dollar',
        AppCurrency.thb => 'Thailändischer Baht',
        AppCurrency.lira => 'Türkische Lira',
        AppCurrency.uah => 'Ukrainische Hrywnja',
        AppCurrency.zar => 'Südafrikanischer Rand',
      };
  @override
  String get rateTypeHelp =>
      'Die Angabe erscheint im PDF. Die App berechnet keine Steuern oder Abzüge.';
  @override
  String get categoryTitle => 'Schichtarten';
  @override
  String get categoryHelp =>
      'Mindestens eine Schichtart bleibt aktiv. Frühere Einträge bleiben erhalten.';
  @override
  String get newCategory => 'Neue Schichtart';
  @override
  String get duplicateCategory => 'Name bereits vergeben';
  @override
  String get addCategory => 'Hinzufügen';
  @override
  String get profileEdit => 'Arbeitsprofil und Unternehmen bearbeiten';
  @override
  String get pdfColNote => 'Notiz';

  @override
  String get appTagline => 'Arbeitszeit einfach stempeln';
  @override
  String get loading => 'Wird geladen …';
  @override
  String get save => 'Speichern';
  @override
  String get cancel => 'Abbrechen';
  @override
  String get delete => 'Löschen';
  @override
  String get edit => 'Bearbeiten';
  @override
  String get close => 'Schließen';
  @override
  String get next => 'Weiter';
  @override
  String get back => 'Zurück';
  @override
  String get skip => 'Überspringen';
  @override
  String get finish => 'Fertig';
  @override
  String get ok => 'OK';
  @override
  String get today => 'Heute';
  @override
  String get errorGeneric => 'Etwas ist schiefgelaufen. Bitte versuchen Sie es erneut.';

  // Navigation
  @override
  String get navPunch => 'Stempeln';
  @override
  String get navCalendar => 'Kalender';
  @override
  String get navAnalytics => 'Auswertung';
  @override
  String get navSettings => 'Einstellungen';

  // Datum & Zeit
  static const _weekdays = ['Mo', 'Di', 'Mi', 'Do', 'Fr', 'Sa', 'So'];
  static const _months = [
    'Januar',
    'Februar',
    'März',
    'April',
    'Mai',
    'Juni',
    'Juli',
    'August',
    'September',
    'Oktober',
    'November',
    'Dezember',
  ];

  @override
  String weekdayShort(int weekday) => _weekdays[(weekday - 1) % 7];
  @override
  String monthName(int month) => _months[(month - 1) % 12];
  @override
  String formatDate(DateTime d) =>
      '${weekdayShort(d.weekday)}, ${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}';
  @override
  String formatDateTime(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}.${d.month.toString().padLeft(2, '0')}.${d.year}, ${formatTimeHm(d)} Uhr';

  // Enums
  @override
  String categoryLabel(ShiftCategory c) => switch (c) {
        ShiftCategory.regular => 'Regelschicht',
        ShiftCategory.early => 'Frühschicht',
        ShiftCategory.late => 'Spätschicht',
        ShiftCategory.night => 'Nachtschicht',
        ShiftCategory.overtime => 'Überstunden',
        ShiftCategory.project => 'Projekt',
        _ => c.label,
      };
  @override
  String sourceLabel(ShiftSource s) => switch (s) {
        ShiftSource.punch => 'Stempel',
        ShiftSource.manual => 'Manuell',
        ShiftSource.voice => 'Sprache',
      };
  @override
  String periodKindLabel(PeriodKind k) => switch (k) {
        PeriodKind.week => 'Woche',
        PeriodKind.day => 'Tag',
        PeriodKind.month => 'Monat',
        PeriodKind.year => 'Jahr',
        PeriodKind.range => 'Zeitraum',
      };
  @override
  String roundingModeLabel(RoundingMode m) => switch (m) {
        RoundingMode.none => 'Exakt (ohne Rundung)',
        RoundingMode.threshold => 'Schwellenwert',
        RoundingMode.up => 'Immer aufrunden',
        RoundingMode.down => 'Immer abrunden',
      };
  @override
  String roundingModeDescription(RoundingMode m) => switch (m) {
        RoundingMode.none => 'Minutengenaue Abrechnung',
        RoundingMode.threshold => 'Aufrunden ab einer festgelegten Minute',
        RoundingMode.up => 'Jeder angefangene Block zählt voll',
        RoundingMode.down => 'Nur vollständig abgeschlossene Blöcke zählen',
      };
  @override
  String roundingOutcomeText(ShiftCalculation c) => switch (c.outcome) {
        RoundingOutcome.exact => 'Exakte Minuten (ohne Rundung)',
        RoundingOutcome.roundedUp => 'Aufgerundet auf ${c.intervalMinutes}-Min.-Takt',
        RoundingOutcome.roundedDown => 'Abgerundet auf ${c.intervalMinutes}-Min.-Takt',
        RoundingOutcome.thresholdUp =>
          'Ab ${c.thresholdMinutes} Min. aufgerundet (${c.intervalMinutes}-Min.-Takt)',
        RoundingOutcome.thresholdDown =>
          'Unter ${c.thresholdMinutes} Min. abgerundet (${c.intervalMinutes}-Min.-Takt)',
      };
  @override
  String pdfRoundingDescription(RoundingSettings r) => switch (r.mode) {
        RoundingMode.none => 'Exakt (keine Rundung)',
        RoundingMode.up => '${r.intervalMinutes} Min. (immer aufrunden)',
        RoundingMode.down => '${r.intervalMinutes} Min. (immer abrunden)',
        RoundingMode.threshold => '${r.intervalMinutes} Min. (Schwelle ${r.thresholdMinutes} Min.)',
      };
  @override
  String shiftsCount(int n) => n == 1 ? '1 Schicht' : '$n Schichten';
  @override
  String workedDaysInMonth(int n) =>
      n == 1 ? '1 Arbeitstag in diesem Monat' : '$n Arbeitstage in diesem Monat';

  // Stempeln
  @override
  String get punchStart => 'Schicht starten';
  @override
  String get punchStop => 'Schicht beenden';
  @override
  String punchRunningSince(String t) => 'Läuft seit $t Uhr';
  @override
  String get punchIdleHint => 'Tippen Sie auf den Stempel, um Ihre Schicht zu starten.';
  @override
  String get punchRunningHint => 'Tippen Sie erneut, um die Schicht zu beenden und zu speichern.';
  @override
  String get punchTodayTitle => 'Heute';
  @override
  String get punchMonthTitle => 'Dieser Monat';
  @override
  String get punchRecentTitle => 'Letzte Schichten';
  @override
  String get punchNoShifts => 'Noch keine Schichten erfasst.';
  @override
  String get punchCategoryTitle => 'Schichtart';
  @override
  String get punchStartedMessage => 'Schicht gestartet.';
  @override
  String punchSavedMessage(String e) => 'Schicht gespeichert: $e';
  @override
  String get rawTime => 'Rohzeit';
  @override
  String get roundedTime => 'Gerundet';
  @override
  String get earnings => 'Verdienst';
  @override
  String get addManually => 'Manuell eintragen';
  @override
  String get voiceEntry => 'Per Sprache eintragen';

  // Editor
  @override
  String get editorAddTitle => 'Schicht eintragen';
  @override
  String get editorEditTitle => 'Schicht bearbeiten';
  @override
  String get editorDate => 'Datum';
  @override
  String get editorStart => 'Beginn';
  @override
  String get editorEnd => 'Ende';
  @override
  String get editorCategory => 'Schichtart';
  @override
  String get editorNote => 'Notiz (optional)';
  @override
  String get editorNextDayHint => 'Das Ende liegt am Folgetag.';
  @override
  String get editorIdenticalTimes => 'Beginn und Ende dürfen nicht identisch sein.';
  @override
  String get editorPreview => 'Berechnung';
  @override
  String get shiftSavedMessage => 'Schicht gespeichert.';
  @override
  String get shiftDeletedMessage => 'Schicht gelöscht.';
  @override
  String get deleteTitle => 'Schicht löschen?';
  @override
  String get deleteBody => 'Dieser Eintrag wird dauerhaft von diesem Gerät entfernt.';

  // Kalender
  @override
  String get calendarTitle => 'Kalender';
  @override
  String get legendWorked => 'Gestempelt';
  @override
  String get legendNoPunch => 'Keine Stempelung';
  @override
  String get legendToday => 'Heute';
  @override
  String get calendarNoShifts => 'An diesem Tag wurde nicht gestempelt.';
  @override
  String get calendarAddForDay => 'Schicht für diesen Tag eintragen';
  @override
  String get calendarPrevMonth => 'Vorheriger Monat';
  @override
  String get calendarNextMonth => 'Nächster Monat';

  // Auswertung
  @override
  String get analyticsTitle => 'Auswertung';
  @override
  String get pickDate => 'Datum wählen';
  @override
  String get pickRange => 'Zeitraum wählen';
  @override
  String rangeLabel(String from, String to) => '$from bis $to';
  @override
  String get exportPdf => 'Als PDF exportieren';
  @override
  String get pdfFailedMessage => 'Der PDF-Export ist fehlgeschlagen.';
  @override
  String get analyticsNoShifts => 'Keine Schichten im gewählten Zeitraum.';
  @override
  String get previousPeriod => 'Vorheriger Zeitraum';
  @override
  String get nextPeriod => 'Nächster Zeitraum';
  @override
  String get analyticsSummaryTitle => 'Zusammenfassung';

  // PDF
  @override
  String get pdfTitle => 'StempelTakt – Arbeitszeit- & Verdienstbericht';
  @override
  String get pdfPeriod => 'Zeitraum';
  @override
  String get pdfCreated => 'Erstellt';
  @override
  String get pdfRate => 'Stundensatz';
  @override
  String get pdfRounding => 'Rundung';
  @override
  String get pdfSummary => 'Zusammenfassung';
  @override
  String get pdfShifts => 'Einzelne Schichten';
  @override
  String get pdfTotalEarnings => 'Gesamtverdienst';
  @override
  String get pdfColDate => 'Datum';
  @override
  String get pdfColTime => 'Zeit';
  @override
  String get pdfColCategory => 'Schichtart';
  @override
  String get pdfColHours => 'Stunden';
  @override
  String get pdfColEarnings => 'Verdienst';
  @override
  String get pdfEmpty => 'Keine Schichten im ausgewählten Zeitraum.';
  @override
  String get pdfFilePrefix => 'Bericht';

  // Sprachsteuerung
  @override
  String get voiceTitle => 'Sprachsteuerung';
  @override
  String get voiceExample => 'Heute von 9 bis 17 Uhr, davon zwei Stunden Überstunden';
  @override
  String get voiceIdleHint => 'Tippen Sie auf das Mikrofon und sagen Sie zum Beispiel:';
  @override
  String get voiceListening => 'Ich höre zu …';
  @override
  String get voiceStartListening => 'Aufnahme starten';
  @override
  String get voiceStopListening => 'Aufnahme beenden';
  @override
  String get voiceTypeHint => 'Oder Befehl hier eintippen';
  @override
  String get voiceInterpret => 'Befehl auswerten';
  @override
  String get voiceHeard => 'Erkannter Text';
  @override
  String voiceRecognized(VoiceParseResult r) =>
      'Erkannt: ${voiceDateLabel(r.dateKind, r.date)}, ${r.startHm} – ${r.endHm} Uhr (${categoryLabel(r.category)})';
  @override
  String voiceError(VoiceParseError e) => switch (e) {
        VoiceParseError.invalidOvertime => invalidOvertime,
        VoiceParseError.emptyInput =>
          'Kein Sprachtext erkannt. Bitte erneut sprechen oder manuell eintragen.',
        VoiceParseError.noTimeRange =>
          'Zeitspanne nicht eindeutig erkannt. Beispiel: „$voiceExample“.',
        VoiceParseError.invalidTime => 'Ungültige Uhrzeit erkannt. Bitte prüfen Sie Ihre Angabe.',
        VoiceParseError.identicalTimes =>
          'Beginn und Ende sind identisch. Bitte prüfen Sie Ihre Angabe.',
      };
  @override
  String get voiceUnavailable =>
      'Die Spracherkennung ist auf diesem Gerät nicht verfügbar. Sie können den Befehl eintippen oder manuell eintragen.';
  @override
  String get voicePermissionDenied =>
      'Der Mikrofonzugriff wurde nicht erlaubt. Sie können den Befehl eintippen oder manuell eintragen.';
  @override
  String get voiceEnterManually => 'Manuell eintragen';
  @override
  String get voiceConfirm => 'Eintrag speichern';
  @override
  String get micConsentTitle => 'Mikrofon für Sprachsteuerung?';
  @override
  String get micConsentBody =>
      'StempelTakt nutzt das Mikrofon nur, solange Sie die Aufnahme aktiv gestartet haben. Der Sprachdienst kann Audio zur Verarbeitung an den Betriebssystem-Anbieter senden. Ohne Freigabe können Sie Befehle eintippen oder Schichten manuell eintragen.';
  @override
  String get micConsentAllow => 'Erlauben';
  @override
  String get micConsentDeny => 'Nicht jetzt';

  @override
  String voiceDateLabel(VoiceDateKind kind, DateTime date) => switch (kind) {
        VoiceDateKind.today => 'Heute',
        VoiceDateKind.yesterday => 'Gestern',
        VoiceDateKind.dayBeforeYesterday => 'Vorgestern',
        VoiceDateKind.tomorrow => 'Morgen',
        VoiceDateKind.explicit => formatDate(date),
      };

  // Einstellungen
  @override
  String get settingsTitle => 'Einstellungen';
  @override
  String get languageSection => 'Sprache';
  @override
  String get languageHelp => 'Die gesamte App wechselt sofort die Sprache.';
  @override
  String get rateSection => 'Stundensatz';
  @override
  String get rateLabel => 'Stundensatz';
  @override
  String get rateHelp => 'Der Verdienst wird anteilig berechnet: Stundensatz × gerundete Stunden.';
  @override
  String get rateInvalid => 'Bitte geben Sie eine gültige Zahl ein.';
  @override
  String get roundingSection => 'Rundungslogik';
  @override
  String get roundingIntervalTitle => 'Rundungsintervall (Blockgröße)';
  @override
  String intervalOption(int m) => '$m Min.';
  @override
  String get thresholdTitle => 'Schwellenwert (ab wann aufgerundet wird)';
  @override
  String thresholdValue(int m) => 'ab $m Min.';
  @override
  String thresholdHelp(int interval, int threshold) =>
      'Beispiel: Bei einem $interval-Min.-Takt wird ab $threshold angebrochenen Minuten auf den nächsten Block aufgerundet, darunter abgerundet.';
  @override
  String get previewTitle => 'Rechenvorschau';
  @override
  String previewMinutes(int m) => '$m Min. Arbeit';
  @override
  String get complianceSection => 'Rechtliches & Zustimmung';
  @override
  String get complianceIntro => 'Ihre Zustimmung ist lokal gespeichert und jederzeit einsehbar.';
  @override
  String consentAcceptedOn(String date) => 'Zugestimmt am $date';
  @override
  String get consentAgbItem => 'AGB akzeptiert';
  @override
  String get consentPrivacyItem => 'Datenschutzerklärung akzeptiert';
  @override
  String get consentPermissionsItem => 'Berechtigungshinweise zur Kenntnis genommen';
  @override
  String get microphoneToggle => 'Mikrofon für Sprachsteuerung erlauben';
  @override
  String get microphoneToggleHelp =>
      'Optional. Ohne Freigabe funktioniert die manuelle Eingabe uneingeschränkt.';
  @override
  String get viewLegal => 'AGB, Datenschutz & Store-Hinweise lesen';
  @override
  String get revokeConsent => 'Zustimmung widerrufen';
  @override
  String get revokeTitle => 'Zustimmung widerrufen?';
  @override
  String get revokeBody =>
      'Die App ist danach erst wieder nutzbar, wenn Sie erneut zustimmen. Ihre gespeicherten Schichten bleiben erhalten.';
  @override
  String get helpSection => 'Hilfe';
  @override
  String get replayTour => 'Fokus-Anleitung erneut abspielen';
  @override
  String get replayTourHelp =>
      'Zeigt Schritt für Schritt, was die wichtigsten Bereiche der App tun.';
  @override
  String get aboutSection => 'Über StempelTakt';
  @override
  String get versionLabel => 'Version';

  // Consent
  @override
  String get consentTitle => 'Willkommen bei StempelTakt';
  @override
  String get consentIntro =>
      'Bevor Sie starten, lesen und bestätigen Sie bitte die folgenden Punkte. Alle Daten bleiben ausschließlich auf Ihrem Gerät.';
  @override
  String get consentAgbCheck =>
      'Ich akzeptiere die AGB inklusive des Hinweises, erfasste Zeiten und Berechnungen eigenverantwortlich zu prüfen.';
  @override
  String get consentPrivacyCheck => 'Ich habe die Datenschutzerklärung gelesen und akzeptiere sie.';
  @override
  String get consentPermissionsCheck =>
      'Ich habe die Berechtigungs- und Store-Hinweise zur Kenntnis genommen (Mikrofon und Dateifreigabe nur optional auf Anfrage).';
  @override
  String get consentRead => 'Lesen';
  @override
  String get consentContinue => 'Weiter';
  @override
  String get consentMissingHint => 'Bitte setzen Sie alle drei Häkchen, um fortzufahren.';

  // Rechtstexte
  @override
  String get legalTitle => 'Rechtliches';
  @override
  String get legalTabPrivacy => 'Datenschutz';
  @override
  String get legalTabAgb => 'AGB';
  @override
  String get legalTabStore => 'Store-Hinweise';
  @override
  String get privacyHeading => 'Datenschutzerklärung';
  @override
  List<String> get privacyParagraphs => const [
        'Im Unternehmermodus speichern Sie Mitarbeiterprofile, Löhne, Zeiten, Pausen, Notizen und Korrekturen lokal. Informieren Sie das Team und beschränken Sie Zugriff und Aufbewahrung. Die optionale Gerätesperre nutzt die Systemauthentifizierung. Der Sperrbildschirm zeigt nur Teamzahlen und die Zeit seit dem frühesten laufenden Start.',
        'Verantwortlich: [Name / Firma, Anschrift, E-Mail – bitte vor Veröffentlichung eintragen].',
        'StempelTakt arbeitet offline-first. Alle Arbeitszeiten, Stempel-Ereignisse, Stundensätze, Rundungs- und Spracheinstellungen werden ausschließlich lokal auf Ihrem Gerät in einer SQLite-Datenbank (Drift) gespeichert.',
        'StempelTakt synchronisiert Ihre Schichten nicht mit einem Server. Die App enthält keine Werbung, keine Tracker und keine Analyse-Dienste.',
        'Mikrofon / Spracherkennung: Der Mikrofonzugriff wird nur nach Ihrer ausdrücklichen Freigabe und nur während einer aktiv gestarteten Aufnahme genutzt. Die Umwandlung von Sprache in Text erfolgt durch die Spracherkennung Ihres Betriebssystems (Android bzw. iOS); je nach Gerät und Einstellung kann diese Daten an den Betriebssystem-Anbieter übermitteln. Alternativ können Sie Befehle eintippen oder Schichten manuell erfassen.',
        'Datei-Export: PDF-Berichte werden lokal auf Ihrem Gerät erzeugt. Sie werden nur auf Ihren Wunsch über den Teilen-Dialog des Betriebssystems weitergegeben.',
        'Ihre Rechte: Sie können Einträge jederzeit bearbeiten und löschen. Durch Deinstallation der App werden alle lokal gespeicherten Daten entfernt. Ihre Zustimmung können Sie unter Einstellungen → Rechtliches widerrufen.',
      ];
  @override
  String get agbHeading => 'Allgemeine Nutzungsbedingungen (AGB)';
  @override
  List<String> get agbParagraphs => const [
        'StempelTakt ist ein Werkzeug für Privatpersonen und Betriebe zur Dokumentation von Arbeitszeiten und zur unverbindlichen Vorabberechnung von Vergütungsansprüchen anhand selbst gewählter Rundungsregeln.',
        'Die Berechnungen sind Hilfswerte. Maßgeblich sind Ihr Arbeitsvertrag, geltende Gesetze und Tarifverträge sowie die Abrechnung Ihres Arbeitgebers.',
        'Haftungshinweis: Die App ersetzt keine steuerliche, arbeitsrechtliche oder lohnbuchhalterische Beratung. Nutzer sind selbst dafür verantwortlich, erfasste Zeiten und Exporte vor der Weitergabe auf Vollständigkeit und Richtigkeit zu prüfen.',
        'Sichern Sie Teamdaten bei Bedarf verschlüsselt in einer lokalen Datei. Die Wiederherstellung erfordert das Passwort und einen leeren Betrieb. Private Daten und externe PDF-Dateien sind nicht enthalten.',
        'Anbieter-Angaben und Haftungsbeschränkungen: [bitte vor Veröffentlichung anwaltlich prüfen und ergänzen].',
      ];
  @override
  String get storeHeading => 'App-Store- & Google-Play-Hinweise';
  @override
  List<String> get storeParagraphs => const [
        'Berechtigungen werden zweckgebunden erklärt: Mikrofon (und Spracherkennung auf iOS) ausschließlich für die optionale Sprachsteuerung; Dateiauswahl für PDF und verschlüsselte Teamsicherungen auf Ihren Wunsch.',
        'Wird eine Berechtigung verweigert, bleibt die Kernfunktion der manuellen Stempel- und Zeiterfassung vollständig nutzbar.',
        'Sie behalten jederzeit die volle Datenhoheit: Einträge lassen sich einzeln bearbeiten, löschen oder lokal als PDF sichern.',
        'Datenschutz-Angaben in den Stores: Es werden keine Daten an den Anbieter übermittelt und keine Daten mit Dritten geteilt.',
      ];

  // Tour
  @override
  String tourTitle(TourStep step) => switch (step) {
        TourStep.punch => 'Der Stempel-Button',
        TourStep.shifts => 'Schichtart & Schichten',
        TourStep.voice => 'Sprachsteuerung',
        TourStep.calendar => 'Kalender',
        TourStep.analytics => 'Auswertung nach Zeitraum',
        TourStep.export => 'PDF-Export',
        TourStep.rounding => 'Stundensatz & Rundung',
        TourStep.legalHelp => 'Sprache, Rechtliches & Hilfe',
      };
  @override
  String tourBody(TourStep step) => switch (step) {
        TourStep.punch =>
          'Ein Tipp startet Ihre Schicht, ein weiterer Tipp beendet und speichert sie. Der Button pulsiert, solange die Zeit läuft.',
        TourStep.shifts =>
          'Wählen Sie vor dem Stempeln die Schichtart und optional das Unternehmen. Beides lässt sich später im Eintrag ändern.',
        TourStep.voice =>
          'Per Sprache tragen Sie Schichten nach: „Heute von 9 bis 17 Uhr, davon zwei Stunden Überstunden“. Sie bestätigen den Eintrag vor dem Speichern.',
        TourStep.calendar =>
          'Tippen Sie auf den Monatsnamen, um durch Monate und Jahre zu scrollen. „Heute“ springt zurück. Hellblau markiert heute, Dunkelblau Arbeitstage. Treffen beide zu, ist der Tag zweifarbig.',
        TourStep.analytics =>
          'Wählen Sie Tag, Woche, Monat, Jahr oder einen freien Zeitraum. Mit dem Unternehmensfilter sehen Sie die jeweiligen Zeiten und Verdienste.',
        TourStep.export =>
          'Für getrennte PDFs wählen Sie vor dem Export jeweils ein Unternehmen. Prüfen Sie die Auswahl vor dem Teilen.',
        TourStep.rounding =>
          'Legen Sie Ihren Stundensatz fest und wie gerundet wird, z. B. auf halbe oder volle Stunden ab einem Schwellenwert. Die Rechenvorschau zeigt sofort das Ergebnis.',
        TourStep.legalHelp =>
          'Oben wechseln Sie zum Unternehmermodus für Mitarbeiter, Teamzeiten und Berichte. Hier ändern Sie die Sprache, lesen die Hinweise oder starten die Anleitung erneut. Das Löschen aller Daten erfordert die Eingabe LÖSCHEN.',
      };
  @override
  String get tourNext => 'Weiter';
  @override
  String get tourBack => 'Zurück';
  @override
  String get tourSkip => 'Überspringen';
  @override
  String get tourFinish => 'Los geht’s';
  @override
  String tourProgress(int i, int n) => 'Schritt $i von $n';
}
