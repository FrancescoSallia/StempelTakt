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
      'Use Break and Resume to track breaks. Start time and breaks are saved even when the app is closed.';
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
  String get punchRunningHint => 'Tap Break or use the punch button to finish your shift.';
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
  String get roundingHelpText => 'Rounding applies to time worked after breaks. Start and end times stay unchanged.';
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
  String get consentPrivacyItem =>
      'Privacy notice acknowledged';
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
      'Please read the notices below. Time tracking works offline. Optional speech services and export destinations you choose may transfer data.';
  @override
  String get consentAgbCheck =>
      'I accept the Terms of Use, including the note that I am responsible for checking recorded times and calculations.';
  @override
  String get consentPrivacyCheck =>
      'I have read the privacy notice.';
  @override
  String get consentPermissionsCheck =>
      'I have read the permissions and store notices. Device permissions are granted separately.';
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
        'Provider and privacy contact\n'
        '$legalContact\n\n'
        'Francesco Sallia is the controller for enquiries you send to the provider. The app does not send him your time records. He cannot access, change or erase your local database remotely.',
        'What the device stores\n'
        'StempelTakt records working time, calculates hours and estimated pay, and creates reports. A local SQLite database stores the names, employers, shift types, start and end times, breaks, overtime, notes, rates, currencies and rounding rules you enter. It also stores active timers, language, preferences and the time you confirmed the notices.\n\n'
        'Team records can also include employee IDs, roles, hire dates, colours, rate history and previous versions of edited shifts. Switching modes retains both sets of records and running timers. The app does not make automated employment or pay decisions.',
        'Responsibility in the workplace\n'
        'A business that determines why and how employee data is processed is the controller for that use. Employees should contact the business for access, corrections and other rights. The business must separately explain its contact details, purposes, legal bases, data sources, recipients, retention periods and employee rights. Acknowledging these notices does not replace that information or any required employee consent.\n\n'
        'Depending on the purpose, processing may be necessary to perform an employment contract or comply with a legal obligation under Article 6(1)(b) or (c) GDPR. In Germany, also assess section 26 of the Federal Data Protection Act. Record only what is needed. Avoid diagnoses and other sensitive details in free text.',
        'Device security and lock screen\n'
        'The app has no user accounts, cloud service, device sync, advertising, built-in analytics or trackers. The local database has no separate app password. Secure your device and restrict access. The optional team lock uses system authentication. The app receives the outcome, not fingerprints or facial images.\n\n'
        'Others may see the shift type, including custom labels, start time and duration on your personal lock screen. In business mode it shows counts of people working and on break and the time since the earliest active start. You can restrict visibility in device settings.',
        'Voice input and external services\n'
        'When you start voice input, your device’s speech service processes microphone audio. Depending on the system, provider and settings, audio and text may be processed on external servers. StempelTakt does not save an audio file. Check the recognised text before saving. You can type instead and revoke microphone access in system settings at any time.\n\n'
        'PDFs are created locally and can contain names, times, pay and notes. Time-only reports can also include notes. Exporting may create temporary copies. You choose the destination and recipients. A selected app or file service may store files online. Consult each service’s privacy notice for its processing, possible transfers outside the EEA and retention periods.',
        'Retention, backups and deletion\n'
        'Records remain on the device until deleted. They do not expire automatically. Archived employees remain in reports. Deleting a team shift removes its breaks and earlier versions. Deleting an archived profile also removes its shifts and rate history. Businesses must check retention duties and erase data when it is no longer needed.\n\n'
        'Settings let you erase team data in business mode and all app data in personal mode. If a business exists, you can also erase personal records separately. Withdrawing your acknowledgement in personal mode retains shifts. Delete exported PDFs, encrypted team backups and shared copies separately. Restoring a backup can bring back older records.',
        'Contact and your rights\n'
        'If you contact the provider, he uses your contact details and message to respond. Contractual and pre-contractual enquiries fall under Article 6(1)(b) GDPR. Other enquiries rely on the legitimate interest in responding under Article 6(1)(f). Without contact details a reply may be impossible. When you use email, the email services involved process the addresses and message for delivery. Do not send actual employee records. Enquiries are deleted once resolved unless retention is required by law or needed to defend legal claims.\n\n'
        'Subject to applicable conditions, you can ask the relevant controller for access, correction, erasure, restriction and data portability. You may object to processing based on legitimate interests for reasons relating to your particular situation. You may withdraw consent for the future. You may lodge a complaint with a data protection authority, particularly where you live or work.',
      ];
  @override
  String get agbHeading => 'Terms of Use';
  @override
  List<String> get agbParagraphs => const [
        'Provider and scope\n'
        '$legalContact\n\n'
        'These terms apply to personal and business use of StempelTakt. Anyone setting up the app for a business must be authorised to do so. The relevant store and licence terms also apply when obtaining the app through Apple or Google. Mandatory statutory rights remain unaffected.',
        'Use and features\n'
        'You may use the app under the applicable licence to record personal and business working time. Rights to the software remain with their respective owners. Third-party components are subject to their own licences. You may save and share your reports within the limits of your authority.\n\n'
        'StempelTakt works locally on one device. Authorised people manage the team centrally in business mode. There are no employee accounts, remote access or automatic sync. Active shifts continue across mode changes. Start and end depend on the device clock. Check the time after clock changes and travel.',
        'Time records and calculations\n'
        'Check entered and dictated times, breaks, assignments, rounding and exports before use. Overnight shifts count towards the start date. Overtime forms part of working time. The app does not automatically add an overtime premium, convert currencies or calculate taxes or social contributions.\n\n'
        'Pay figures are estimates. Applicable laws, collective agreements and contracts determine actual entitlements. The app does not replace payroll or individual legal or tax advice. Check whether your business needs additional documentation, approvals or tamper-resistant records.',
        'Responsibility for team records\n'
        'Process other people’s data only with proper authority and a lawful basis. Inform employees, secure device access and share reports only with authorised recipients. Check retention duties before deleting data. Deleting a team shift also removes its breaks and edit history.',
        'Backup and recovery\n'
        'Back up important records regularly and before changing devices or uninstalling the app. Damage, loss or deletion can result in lost records. Encrypted team backups include business settings, profiles, rate history, shifts, breaks and corrections. Personal shifts and external PDFs are excluded. A PDF is a report and cannot be restored as a backup.\n\n'
        'Use a long, unique password and keep it separate from the file. The provider cannot reset it. Restore is available only in a business with no employees. It imports the saved business configuration and retains the local lock setting. Check any restored active timers afterwards.',
        'Defects, liability and ending use\n'
        'Statutory rules govern defects and liability for damage. The guidance on checking and backing up data does not limit statutory claims. You can stop using the app at any time. First preserve any required records and separately delete unneeded data and external copies.',
      ];
  @override
  String get storeHeading => 'App Store & Google Play notices';
  @override
  List<String> get storeParagraphs => const [
        'StempelTakt for Android and iOS\n'
        'Manual time tracking needs neither a StempelTakt account nor an internet connection. Apple and Google manage downloads and updates through their stores under their own terms. Acknowledging these notices does not grant device permissions.',
        'Microphone and speech recognition\n'
        'Optional dictation in personal mode requires microphone access and, on iOS, speech recognition permission. The system service may use the internet and send speech to its provider. Avoid confidential details. If you decline, you can still clock in and enter times manually.',
        'Notifications and Live Activities\n'
        'Android may request notification permission for active shifts. Supported iPhones use Live Activities. The display may be visible while locked or be dismissed by the system. If it disappears, the stored shift remains active. Open the app to check or stop it.',
        'Device lock and permissions\n'
        'If you enable the team lock, verify access using a supported method such as a device passcode, fingerprint or Face ID. Protected team records remain locked until verification succeeds. Review and change permissions in your device settings.',
        'PDFs and backup files\n'
        'Choose the destination for reports in the share sheet and the backup location in the file picker. To keep files local, select a device folder without cloud sync. Review names, notes and pay details before sharing. Team backup password encryption does not apply to PDFs.',
        'Contact StempelTakt\n'
        '$legalContact',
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
          'Tap Break to pause work time and Resume to continue. Clocking out also ends an open break. Start time and breaks persist when the app closes.',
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
