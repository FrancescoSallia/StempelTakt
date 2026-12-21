import '../core/formatters.dart';
import '../core/models.dart';
import '../core/voice_parser.dart';
import 'app_strings.dart';

/// English texts.
class StringsEn extends AppStrings {
  @override
  String get eraseAll => 'Delete all data';
  @override
  String get eraseWord => 'DELETE';
  @override
  String get eraseWarning =>
      'This also erases team data and running team timers. This permanently deletes all shifts including any active shift, your profile, settings and consent. Setup restarts. Exported PDFs are kept.';
  @override
  String get erasePrompt => 'Type DELETE to confirm';
  @override
  String get pickMonth => 'Choose month and year';
  @override
  String get sharePdf => 'Share or save PDF';

  @override
  String companyExample(String name) =>
      'Today at $name from 9 am to 5 pm, including two hours of overtime';
  @override
  String get companyLabel => 'Company';
  @override
  String get companyHelp =>
      'Optional for multiple jobs. Select a company before each shift or say its name during voice entry. Filter by company in Analytics to export separate PDFs. Removing a company keeps past shifts intact.';
  @override
  String get addCompany => 'Add company';
  @override
  String get removeCompany => 'Remove from list';
  @override
  String get noCompany => 'Unassigned';
  @override
  String get allCompanies => 'All companies';
  @override
  String get duplicateCompany => 'This company is already listed.';

  const StringsEn();

  @override
  AppLanguage get language => AppLanguage.en;

  // General
  @override
  String get profileSaveFailed => 'Could not save. Please try again.';
  @override
  String get setupTitle => 'Set up';
  @override
  String get profileTitle => 'Work profile';
  @override
  String get setupHelp =>
      'You can edit these details in Settings. Tap the month in Calendar to change the year. Deleting all data in Settings requires typed confirmation.';
  @override
  String get profileDetails => 'Name and hourly rate';
  @override
  String get profileName => 'Name in PDF (optional)';
  @override
  String get profileRate => 'Hourly rate';
  @override
  String rateExample(String amount, int digits) => 'Enter $digits for $amount.';
  @override
  String get currencyLabel => 'Currency';
  @override
  String get currencyHelp =>
      'A new currency applies to new entries only. Check your hourly rate. No conversion is performed.';
  @override
  String get historyHelp =>
      'Clocking in or adding a shift saves the rate and currency. Later changes apply only to new shifts.';
  @override
  String get sessionHelp =>
      'You can close the app after clocking in. The start time stays on your device. Reopen the app to clock out.';
  @override
  String get regularTime => 'Regular time';
  @override
  String get overtimeLabel => 'Overtime included';
  @override
  String get overtimeInput => 'Overtime (e.g. 2 or 1:30)';
  @override
  String get overtimeHelp =>
      'Overtime is included in your hours and paid once at the standard rate. Enter it in the shift editor or by voice.';
  @override
  String get invalidOvertime => 'Check your overtime. It cannot exceed the shift duration.';
  @override
  String currencyName(AppCurrency currency) => switch (currency) {
        AppCurrency.eur => 'Euro',
        AppCurrency.chf => 'Swiss franc',
        AppCurrency.usd => 'US dollar',
        AppCurrency.gbp => 'British pound',
        AppCurrency.aed => 'UAE dirham',
        AppCurrency.aud => 'Australian dollar',
        AppCurrency.brl => 'Brazilian real',
        AppCurrency.cad => 'Canadian dollar',
        AppCurrency.cny => 'Chinese yuan',
        AppCurrency.czk => 'Czech koruna',
        AppCurrency.dkk => 'Danish krone',
        AppCurrency.huf => 'Hungarian forint',
        AppCurrency.inr => 'Indian rupee',
        AppCurrency.jpy => 'Japanese yen',
        AppCurrency.krw => 'South Korean won',
        AppCurrency.kwd => 'Kuwaiti dinar',
        AppCurrency.mad => 'Moroccan dirham',
        AppCurrency.mxn => 'Mexican peso',
        AppCurrency.nok => 'Norwegian krone',
        AppCurrency.nzd => 'New Zealand dollar',
        AppCurrency.pln => 'Polish zloty',
        AppCurrency.ron => 'Romanian leu',
        AppCurrency.rsd => 'Serbian dinar',
        AppCurrency.sar => 'Saudi riyal',
        AppCurrency.sek => 'Swedish krona',
        AppCurrency.sgd => 'Singapore dollar',
        AppCurrency.thb => 'Thai baht',
        AppCurrency.lira => 'Turkish lira',
        AppCurrency.uah => 'Ukrainian hryvnia',
        AppCurrency.zar => 'South African rand',
      };
  @override
  String get rateTypeHelp =>
      'This label appears in the PDF. Taxes and deductions are not calculated.';
  @override
  String get categoryTitle => 'Shift types';
  @override
  String get categoryHelp => 'Keep at least one type active. Previous entries are preserved.';
  @override
  String get newCategory => 'New shift type';
  @override
  String get duplicateCategory => 'Name already in use';
  @override
  String get addCategory => 'Add';
  @override
  String get profileEdit => 'Edit work profile and companies';
  @override
  String get pdfColNote => 'Note';

  @override
  String get appTagline => 'Track your working hours with ease';
  @override
  String get loading => 'Loading …';
  @override
  String get save => 'Save';
  @override
  String get cancel => 'Cancel';
  @override
  String get delete => 'Delete';
  @override
  String get edit => 'Edit';
  @override
  String get close => 'Close';
  @override
  String get next => 'Next';
  @override
  String get back => 'Back';
  @override
  String get skip => 'Skip';
  @override
  String get finish => 'Done';
  @override
  String get ok => 'OK';
  @override
  String get today => 'Today';
  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  // Navigation
  @override
  String get navPunch => 'Punch';
  @override
  String get navCalendar => 'Calendar';
  @override
  String get navAnalytics => 'Reports';
  @override
  String get navSettings => 'Settings';

  // Date & time
  static const _weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  static const _months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  @override
  String weekdayShort(int weekday) => _weekdays[(weekday - 1) % 7];
  @override
  String monthName(int month) => _months[(month - 1) % 12];
  @override
  String formatDate(DateTime d) =>
      '${weekdayShort(d.weekday)}, ${d.day} ${monthName(d.month).substring(0, 3)} ${d.year}';
  @override
  String formatDateTime(DateTime d) =>
      '${d.day} ${monthName(d.month).substring(0, 3)} ${d.year}, ${formatTimeHm(d)}';

  // Enums
  @override
  String categoryLabel(ShiftCategory c) => switch (c) {
        ShiftCategory.regular => 'Regular shift',
        ShiftCategory.early => 'Early shift',
        ShiftCategory.late => 'Late shift',
        ShiftCategory.night => 'Night shift',
        ShiftCategory.overtime => 'Overtime',
        ShiftCategory.project => 'Project',
        _ => c.label,
      };
  @override
  String sourceLabel(ShiftSource s) => switch (s) {
        ShiftSource.punch => 'Punch',
        ShiftSource.manual => 'Manual',
        ShiftSource.voice => 'Voice',
      };
  @override
  String periodKindLabel(PeriodKind k) => switch (k) {
        PeriodKind.week => 'Week',
        PeriodKind.day => 'Day',
        PeriodKind.month => 'Month',
        PeriodKind.year => 'Year',
        PeriodKind.range => 'Range',
      };
  @override
  String roundingModeLabel(RoundingMode m) => switch (m) {
        RoundingMode.none => 'Exact (no rounding)',
        RoundingMode.threshold => 'Threshold',
        RoundingMode.up => 'Always round up',
        RoundingMode.down => 'Always round down',
      };
  @override
  String roundingModeDescription(RoundingMode m) => switch (m) {
        RoundingMode.none => 'Paid to the exact minute',
        RoundingMode.threshold => 'Round up from a minute you define',
        RoundingMode.up => 'Every started block counts in full',
        RoundingMode.down => 'Only fully completed blocks count',
      };
  @override
  String roundingOutcomeText(ShiftCalculation c) => switch (c.outcome) {
        RoundingOutcome.exact => 'Exact minutes (no rounding)',
        RoundingOutcome.roundedUp => 'Rounded up to ${c.intervalMinutes}-min blocks',
        RoundingOutcome.roundedDown => 'Rounded down to ${c.intervalMinutes}-min blocks',
        RoundingOutcome.thresholdUp =>
          'Rounded up from ${c.thresholdMinutes} min (${c.intervalMinutes}-min blocks)',
        RoundingOutcome.thresholdDown =>
          'Rounded down below ${c.thresholdMinutes} min (${c.intervalMinutes}-min blocks)',
      };
  @override
  String pdfRoundingDescription(RoundingSettings r) => switch (r.mode) {
        RoundingMode.none => 'Exact (no rounding)',
        RoundingMode.up => '${r.intervalMinutes} min (always up)',
        RoundingMode.down => '${r.intervalMinutes} min (always down)',
        RoundingMode.threshold => '${r.intervalMinutes} min (threshold ${r.thresholdMinutes} min)',
      };
  @override
  String shiftsCount(int n) => n == 1 ? '1 shift' : '$n shifts';
  @override
  String workedDaysInMonth(int n) =>
      n == 1 ? '1 day worked this month' : '$n days worked this month';

  // Punch
  @override
  String get punchStart => 'Start shift';
  @override
  String get punchStop => 'End shift';
  @override
  String punchRunningSince(String t) => 'Running since $t';
  @override
  String get punchIdleHint => 'Tap the stamp to start your shift.';
  @override
  String get punchRunningHint => 'Tap again to end and save your shift.';
  @override
  String get punchTodayTitle => 'Today';
  @override
  String get punchMonthTitle => 'This month';
  @override
  String get punchRecentTitle => 'Recent shifts';
  @override
  String get punchNoShifts => 'No shifts recorded yet.';
  @override
  String get punchCategoryTitle => 'Shift type';
  @override
  String get punchStartedMessage => 'Shift started.';
  @override
  String punchSavedMessage(String e) => 'Shift saved: $e';
  @override
  String get rawTime => 'Raw time';
  @override
  String get roundedTime => 'Rounded';
  @override
  String get earnings => 'Earnings';
  @override
  String get addManually => 'Add manually';
  @override
  String get voiceEntry => 'Add by voice';

  // Editor
  @override
  String get editorAddTitle => 'Add shift';
  @override
  String get editorEditTitle => 'Edit shift';
  @override
  String get editorDate => 'Date';
  @override
  String get editorStart => 'Start';
  @override
  String get editorEnd => 'End';
  @override
  String get editorCategory => 'Shift type';
  @override
  String get editorNote => 'Note (optional)';
  @override
  String get editorNextDayHint => 'The end falls on the following day.';
  @override
  String get editorIdenticalTimes => 'Start and end must not be identical.';
  @override
  String get editorPreview => 'Calculation';
  @override
  String get shiftSavedMessage => 'Shift saved.';
  @override
  String get shiftDeletedMessage => 'Shift deleted.';
  @override
  String get deleteTitle => 'Delete shift?';
  @override
  String get deleteBody => 'This entry will be permanently removed from this device.';

  // Calendar
  @override
  String get calendarTitle => 'Calendar';
  @override
  String get legendWorked => 'Punched';
  @override
  String get legendNoPunch => 'No punch';
  @override
  String get legendToday => 'Today';
  @override
  String get calendarNoShifts => 'No punch recorded on this day.';
  @override
  String get calendarAddForDay => 'Add a shift for this day';
  @override
  String get calendarPrevMonth => 'Previous month';
  @override
  String get calendarNextMonth => 'Next month';

  // Reports
  @override
  String get analyticsTitle => 'Reports';
  @override
  String get pickDate => 'Pick a date';
  @override
  String get pickRange => 'Pick a range';
  @override
  String rangeLabel(String from, String to) => '$from to $to';
  @override
  String get exportPdf => 'Export as PDF';
  @override
  String get pdfFailedMessage => 'The PDF export failed.';
  @override
  String get analyticsNoShifts => 'No shifts in the selected period.';
  @override
  String get previousPeriod => 'Previous period';
  @override
  String get nextPeriod => 'Next period';
  @override
  String get analyticsSummaryTitle => 'Summary';

  // PDF
  @override
  String get pdfTitle => 'StempelTakt – Working Time & Earnings Report';
  @override
  String get pdfPeriod => 'Period';
  @override
  String get pdfCreated => 'Created';
  @override
  String get pdfRate => 'Hourly rate';
  @override
  String get pdfRounding => 'Rounding';
  @override
  String get pdfSummary => 'Summary';
  @override
  String get pdfShifts => 'Individual shifts';
  @override
  String get pdfTotalEarnings => 'Total earnings';
  @override
  String get pdfColDate => 'Date';
  @override
  String get pdfColTime => 'Time';
  @override
  String get pdfColCategory => 'Shift type';
  @override
  String get pdfColHours => 'Hours';
  @override
  String get pdfColEarnings => 'Earnings';
  @override
  String get pdfEmpty => 'No shifts in the selected period.';
  @override
  String get pdfFilePrefix => 'Report';

  // Voice
  @override
  String get voiceTitle => 'Voice control';
  @override
  String get voiceExample => 'Today from 9 am to 5 pm, including two hours of overtime';
  @override
  String get voiceIdleHint => 'Tap the microphone and say, for example:';
  @override
  String get voiceListening => 'Listening …';
  @override
  String get voiceStartListening => 'Start recording';
  @override
  String get voiceStopListening => 'Stop recording';
  @override
  String get voiceTypeHint => 'Or type your command here';
  @override
  String get voiceInterpret => 'Interpret command';
  @override
  String get voiceHeard => 'Recognized text';
  @override
  String voiceDateLabel(VoiceDateKind kind, DateTime date) => switch (kind) {
        VoiceDateKind.today => 'Today',
        VoiceDateKind.yesterday => 'Yesterday',
        VoiceDateKind.dayBeforeYesterday => 'Day before yesterday',
        VoiceDateKind.tomorrow => 'Tomorrow',
        VoiceDateKind.explicit => formatDate(date),
      };
  @override
  String voiceRecognized(VoiceParseResult r) =>
      'Recognized: ${voiceDateLabel(r.dateKind, r.date)}, ${r.startHm} – ${r.endHm} (${categoryLabel(r.category)})';
  @override
  String voiceError(VoiceParseError e) => switch (e) {
        VoiceParseError.invalidOvertime => invalidOvertime,
        VoiceParseError.emptyInput =>
          'No speech recognized. Please try again or add the shift manually.',
        VoiceParseError.noTimeRange =>
          'Could not clearly understand the time range. Example: "$voiceExample".',
        VoiceParseError.invalidTime => 'Invalid time recognized. Please check what you said.',
        VoiceParseError.identicalTimes =>
          'Start and end are identical. Please check what you said.',
      };
  @override
  String get voiceUnavailable =>
      'Speech recognition is not available on this device. You can type the command or add the shift manually.';
  @override
  String get voicePermissionDenied =>
      'Microphone access was not allowed. You can type the command or add the shift manually.';
  @override
  String get voiceEnterManually => 'Add manually';
  @override
  String get voiceConfirm => 'Save entry';
  @override
  String get micConsentTitle => 'Allow microphone for voice control?';
  @override
  String get micConsentBody =>
      'The microphone is used only when you start recording. Your speech service may send audio to the operating system provider for processing. You can also type or enter shifts manually.';
  @override
  String get micConsentAllow => 'Allow';
  @override
  String get micConsentDeny => 'Not now';

  // Settings
  @override
  String get settingsTitle => 'Settings';
  @override
  String get languageSection => 'Language';
  @override
  String get languageHelp => 'The whole app switches language immediately.';
  @override
  String get rateSection => 'Hourly rate';
  @override
  String get rateLabel => 'Hourly rate';
  @override
  String get rateHelp => 'Earnings are calculated proportionally: hourly rate × rounded hours.';
  @override
  String get rateInvalid => 'Please enter a valid number.';
  @override
  String get roundingSection => 'Rounding';
  @override
  String get roundingIntervalTitle => 'Rounding interval (block size)';
  @override
  String intervalOption(int m) => '$m min';
  @override
  String get thresholdTitle => 'Threshold (when to round up)';
  @override
  String thresholdValue(int m) => 'from $m min';
  @override
  String thresholdHelp(int interval, int threshold) =>
      'Example: with $interval-minute blocks, a started block is rounded up from $threshold minutes and rounded down below that.';
  @override
  String get previewTitle => 'Calculation preview';
  @override
  String previewMinutes(int m) => '$m min worked';
  @override
  String get complianceSection => 'Legal & consent';
  @override
  String get complianceIntro => 'Your consent is stored locally and can be reviewed at any time.';
  @override
  String consentAcceptedOn(String date) => 'Accepted on $date';
  @override
  String get consentAgbItem => 'Terms accepted';
  @override
  String get consentPrivacyItem => 'Privacy policy accepted';
  @override
  String get consentPermissionsItem => 'Permission notices acknowledged';
  @override
  String get microphoneToggle => 'Allow microphone for voice control';
  @override
  String get microphoneToggleHelp => 'Optional. Without it, manual entry works without any limits.';
  @override
  String get viewLegal => 'Read terms, privacy policy & store notices';
  @override
  String get revokeConsent => 'Withdraw consent';
  @override
  String get revokeTitle => 'Withdraw consent?';
  @override
  String get revokeBody =>
      'You will need to accept again before you can use the app. Your saved shifts are kept.';
  @override
  String get helpSection => 'Help';
  @override
  String get replayTour => 'Replay guided tour';
  @override
  String get replayTourHelp => 'Shows step by step what the most important areas of the app do.';
  @override
  String get aboutSection => 'About StempelTakt';
  @override
  String get versionLabel => 'Version';

  // Consent
  @override
  String get consentTitle => 'Welcome to StempelTakt';
  @override
  String get consentIntro =>
      'Before you start, please read and confirm the following. All your data stays exclusively on your device.';
  @override
  String get consentAgbCheck =>
      'I accept the Terms of Use, including the note that I am responsible for checking recorded times and calculations.';
  @override
  String get consentPrivacyCheck => 'I have read and accept the Privacy Policy.';
  @override
  String get consentPermissionsCheck =>
      'I have taken note of the permission and store notices (microphone and file sharing are optional and only used on request).';
  @override
  String get consentRead => 'Read';
  @override
  String get consentContinue => 'Continue';
  @override
  String get consentMissingHint => 'Please tick all three boxes to continue.';

  // Legal
  @override
  String get legalTitle => 'Legal';
  @override
  String get legalTabPrivacy => 'Privacy';
  @override
  String get legalTabAgb => 'Terms';
  @override
  String get legalTabStore => 'Store notices';
  @override
  String get privacyHeading => 'Privacy Policy';
  @override
  List<String> get privacyParagraphs => const [
        'Business mode stores employee profiles, wages, shifts, breaks, notes and corrections locally. Inform staff and restrict access and retention. Optional device authentication uses the operating system. The team lock screen shows counts and elapsed time since the earliest active start.',
        'Controller: [name / company, address, e-mail – please fill in before publishing].',
        'StempelTakt is offline-first. All working times, punch events, hourly rates, rounding and language settings are stored exclusively on your device in a local SQLite database (Drift).',
        'StempelTakt does not sync shifts to a server. The app contains no ads, trackers or analytics.',
        'Microphone / speech recognition: the microphone is only used after your explicit permission and only while a recording you started is running. Speech is converted to text by your operating system\'s speech recognition (Android or iOS); depending on your device and settings this may send data to the operating system vendor. Alternatively you can type commands or add shifts manually.',
        'File export: PDF reports are generated locally on your device. They are only passed on via the operating system\'s share dialog when you ask for it.',
        'Your rights: you can edit and delete entries at any time. Uninstalling the app removes all locally stored data. You can withdraw your consent under Settings → Legal & consent.',
      ];
  @override
  String get agbHeading => 'Terms of Use';
  @override
  List<String> get agbParagraphs => const [
        'StempelTakt is a tool for individuals and businesses for documenting working hours and for a non-binding preliminary calculation of pay based on rounding rules you choose yourself.',
        'Calculations are indicative values. Your employment contract, applicable laws and collective agreements, and your employer\'s payroll are authoritative.',
        'Liability notice: the app does not replace tax, employment-law or payroll advice. Users are responsible for checking recorded times and exports for completeness and accuracy before passing them on.',
        'You can save an encrypted team backup locally. Restoring requires the password and an empty business. Personal data from private mode and external PDFs are excluded.',
        'Provider details and limitations of liability: [please have these reviewed by a lawyer and complete them before publishing].',
      ];
  @override
  String get storeHeading => 'App Store & Google Play notices';
  @override
  List<String> get storeParagraphs => const [
        'Permissions are explained for a specific purpose: microphone (and speech recognition on iOS) only for optional voice control; file access for PDFs and encrypted team backups on request.',
        'If a permission is denied, the core function of manual punching and time tracking remains fully usable.',
        'You keep full control of your data at all times: entries can be edited or deleted individually, or saved locally as a PDF.',
        'Store privacy declarations: no data is transmitted to the provider and no data is shared with third parties.',
      ];

  // Tour
  @override
  String tourTitle(TourStep step) => switch (step) {
        TourStep.punch => 'The punch button',
        TourStep.shifts => 'Shift type & shifts',
        TourStep.voice => 'Voice control',
        TourStep.calendar => 'Calendar',
        TourStep.analytics => 'Reports by period',
        TourStep.export => 'PDF export',
        TourStep.rounding => 'Hourly rate & rounding',
        TourStep.legalHelp => 'Language, legal & help',
      };
  @override
  String tourBody(TourStep step) => switch (step) {
        TourStep.punch =>
          'One tap starts your shift, another tap ends and saves it. The button pulses while time is running.',
        TourStep.shifts =>
          'Select a shift type and optionally a company before clocking in. You can edit both later.',
        TourStep.voice =>
          'Add shifts by voice: "Today from 9 am to 5 pm, including two hours of overtime". You confirm the entry before it is saved.',
        TourStep.calendar =>
          'Tap the month to scroll through months and years. Today takes you back. Light blue marks today, navy marks workdays. Both colors appear if you worked today.',
        TourStep.analytics =>
          'Select a day, week, month, year or custom period. Filter by company to see its hours and earnings.',
        TourStep.export =>
          'For separate PDFs, select one company at a time before exporting. Review your selection before sharing.',
        TourStep.rounding =>
          'Set your hourly rate and how time is rounded, e.g. to half or full hours from a threshold. The preview shows the result instantly.',
        TourStep.legalHelp =>
          'Switch to business mode at the top to manage employees, times and reports. Change languages, read the terms or replay the tour. To delete all data you must type DELETE.',
      };
  @override
  String get tourNext => 'Next';
  @override
  String get tourBack => 'Back';
  @override
  String get tourSkip => 'Skip';
  @override
  String get tourFinish => 'Let\'s go';
  @override
  String tourProgress(int i, int n) => 'Step $i of $n';
}
