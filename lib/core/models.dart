/// Reine Dart-Domänenmodelle von StempelTakt (keine Flutter-Abhängigkeiten).
///
/// Alle Texte, die der Nutzer sieht, stehen NICHT hier, sondern in `lib/l10n/`.
/// Hier gibt es nur Enums und Datenklassen, damit die Logik leicht testbar bleibt.
library;

/// Unterstützte App-Sprachen.
enum AppLanguage {
  de('de'),
  en('en'),
  it('it');

  const AppLanguage(this.code);

  /// Sprachcode, wie er in der Datenbank gespeichert wird.
  final String code;

  static AppLanguage fromCode(String? code) => AppLanguage.values.firstWhere(
        (l) => l.code == code,
        orElse: () => AppLanguage.de,
      );
}

/// Rundungsmodus für gearbeitete Minuten.
enum RoundingMode { none, up, down, threshold }

/// Schichtart. Die Anzeigenamen kommen aus der Lokalisierung.
class ShiftCategory {
  const ShiftCategory._(this.name);
  final String name;
  static const regular = ShiftCategory._('regular');
  static const early = ShiftCategory._('early');
  static const late = ShiftCategory._('late');
  static const night = ShiftCategory._('night');
  static const overtime = ShiftCategory._('overtime');
  static const project = ShiftCategory._('project');

  static const values = [regular, early, late, night, overtime, project];

  /// Der Name bleibt in der Schicht erhalten, auch wenn die eigene Kategorie
  /// später aus der Auswahl entfernt oder umbenannt wird.
  factory ShiftCategory.custom(String label) => ShiftCategory._('custom:${label.trim()}');
  bool get isCustom => name.startsWith('custom:');
  String get label => isCustom ? name.substring('custom:'.length) : name;
  factory ShiftCategory.fromStorage(String key) {
    if (key.startsWith('custom:') && key.length > 7) return ShiftCategory._(key);
    return values.firstWhere((c) => c.name == key, orElse: () => regular);
  }

  @override
  bool operator ==(Object other) => other is ShiftCategory && name == other.name;
  @override
  int get hashCode => name.hashCode;
}

/// Eingabe, Berechnung und PDF teilen dieselbe Genauigkeit. Gespeichert
/// wird der ISO-Code, damit die Reihenfolge der Auswahl frei bleiben kann.
enum AppCurrency {
  eur('EUR'),
  chf('CHF'),
  usd('USD'),
  gbp('GBP'),
  aed('AED'),
  aud('AUD'),
  brl('BRL'),
  cad('CAD'),
  cny('CNY'),
  czk('CZK'),
  dkk('DKK'),
  huf('HUF'),
  inr('INR'),
  jpy('JPY', 0),
  krw('KRW', 0),
  kwd('KWD', 3),
  mad('MAD'),
  mxn('MXN'),
  nok('NOK'),
  nzd('NZD'),
  pln('PLN'),
  ron('RON'),
  rsd('RSD'),
  sar('SAR'),
  sek('SEK'),
  sgd('SGD'),
  thb('THB'),
  lira('TRY'),
  uah('UAH'),
  zar('ZAR');

  const AppCurrency(this.code, [this.decimals = 2]);
  final String code;
  final int decimals;
  int get scale => switch (decimals) { 0 => 1, 3 => 1000, _ => 100 };

  static AppCurrency fromCode(String? code) =>
      values.firstWhere((currency) => currency.code == code, orElse: () => eur);
}

enum RateType { neutral, gross, net }

/// Die Reihenfolge der aktiven Schichtarten legt die Vorauswahl fest.
class WorkProfile {
  const WorkProfile(
      {this.name = '',
      this.rateType = RateType.neutral,
      this.currency = AppCurrency.eur,
      this.companies = const [],
      this.categories = ShiftCategory.values,
      this.setupPending = false});
  final String name;
  final RateType rateType;
  final AppCurrency currency;
  final List<String> companies;
  final List<ShiftCategory> categories;
  final bool setupPending;

  WorkProfile copyWith(
          {String? name,
          RateType? rateType,
          AppCurrency? currency,
          List<String>? companies,
          List<ShiftCategory>? categories,
          bool? setupPending}) =>
      WorkProfile(
          name: name ?? this.name,
          rateType: rateType ?? this.rateType,
          currency: currency ?? this.currency,
          companies: companies ?? this.companies,
          categories: categories ?? this.categories,
          setupPending: setupPending ?? this.setupPending);

  ShiftCategory available(ShiftCategory selected) =>
      categories.contains(selected) ? selected : categories.first;
}

/// Woher ein Eintrag stammt.
enum ShiftSource { punch, manual, voice }

/// Zeitraum-Art der Auswertung.
enum PeriodKind { day, week, month, year, range }

/// Schritte der Fokus-Anleitung (Spotlight-Tour).
enum TourStep {
  punch,
  shifts,
  voice,
  calendar,
  analytics,
  export,
  rounding,
  legalHelp,
}

/// Rundungs-Einstellungen.
class RoundingSettings {
  const RoundingSettings({
    this.mode = RoundingMode.threshold,
    this.intervalMinutes = 30,
    this.thresholdMinutes = 15,
  });

  final RoundingMode mode;

  /// Blockgröße in Minuten (15, 30 oder 60).
  final int intervalMinutes;

  /// Ab so vielen Minuten im angebrochenen Block wird aufgerundet.
  final int thresholdMinutes;

  static const allowedIntervals = [15, 30, 60];

  RoundingSettings copyWith({
    RoundingMode? mode,
    int? intervalMinutes,
    int? thresholdMinutes,
  }) =>
      RoundingSettings(
        mode: mode ?? this.mode,
        intervalMinutes: intervalMinutes ?? this.intervalMinutes,
        thresholdMinutes: thresholdMinutes ?? this.thresholdMinutes,
      ).normalized();

  /// Hält den Schwellenwert immer im Bereich 1..Intervall.
  RoundingSettings normalized() {
    // Ein Intervall von null würde die Restberechnung unmöglich machen. Beim
    // Wechsel auf kürzere Intervalle muss auch die bisherige Schwelle
    // hineinpassen.
    final interval = intervalMinutes < 1 ? 1 : intervalMinutes;
    final threshold = thresholdMinutes.clamp(1, interval);
    return RoundingSettings._raw(mode, interval, threshold);
  }

  const RoundingSettings._raw(
    this.mode,
    this.intervalMinutes,
    this.thresholdMinutes,
  );

  @override
  bool operator ==(Object other) =>
      other is RoundingSettings &&
      other.mode == mode &&
      other.intervalMinutes == intervalMinutes &&
      other.thresholdMinutes == thresholdMinutes;

  @override
  int get hashCode => Object.hash(mode, intervalMinutes, thresholdMinutes);
}

/// Zustimmungen (AGB, Datenschutz, Berechtigungen) – lokal gespeichert.
class ConsentSettings {
  const ConsentSettings({
    this.agbAccepted = false,
    this.privacyAccepted = false,
    this.permissionsAccepted = false,
    this.microphoneEnabled = false,
    this.acceptedAt,
  });

  final bool agbAccepted;
  final bool privacyAccepted;
  final bool permissionsAccepted;

  /// Optionale Mikrofon-Freigabe für die Sprachsteuerung.
  final bool microphoneEnabled;
  final DateTime? acceptedAt;

  /// Die App darf erst genutzt werden, wenn alle Pflicht-Häkchen gesetzt sind.
  bool get isComplete => agbAccepted && privacyAccepted && permissionsAccepted;

  ConsentSettings copyWith({
    bool? agbAccepted,
    bool? privacyAccepted,
    bool? permissionsAccepted,
    bool? microphoneEnabled,
    DateTime? acceptedAt,
  }) =>
      ConsentSettings(
        agbAccepted: agbAccepted ?? this.agbAccepted,
        privacyAccepted: privacyAccepted ?? this.privacyAccepted,
        permissionsAccepted: permissionsAccepted ?? this.permissionsAccepted,
        microphoneEnabled: microphoneEnabled ?? this.microphoneEnabled,
        acceptedAt: acceptedAt ?? this.acceptedAt,
      );
}

/// Alle persistenten App-Einstellungen.
class AppSettings {
  const AppSettings({
    this.hourlyRate = 15.0,
    this.rounding = const RoundingSettings(),
    this.consent = const ConsentSettings(),
    this.language = AppLanguage.de,
    this.tourCompleted = false,
    this.profile = const WorkProfile(),
  });

  final double hourlyRate;
  final RoundingSettings rounding;
  final ConsentSettings consent;
  final AppLanguage language;

  /// `true`, sobald die einmalige Fokus-Anleitung abgeschlossen/übersprungen wurde.
  final bool tourCompleted;
  final WorkProfile profile;

  AppSettings copyWith({
    double? hourlyRate,
    RoundingSettings? rounding,
    ConsentSettings? consent,
    AppLanguage? language,
    bool? tourCompleted,
    WorkProfile? profile,
  }) =>
      AppSettings(
        hourlyRate: hourlyRate ?? this.hourlyRate,
        rounding: rounding ?? this.rounding,
        consent: consent ?? this.consent,
        language: language ?? this.language,
        tourCompleted: tourCompleted ?? this.tourCompleted,
        profile: profile ?? this.profile,
      );
}

/// Einmal beim Erfassen festgehalten. Bei einem Profilwechsel behalten auch
/// noch laufende Sitzungen den vereinbarten Satz und die Kennzeichnung.
typedef PayTerms = ({double rate, AppCurrency currency, RateType type});
typedef PayGroup = ({AppCurrency currency, RateType type});

extension PaySettings on AppSettings {
  PayTerms get pay => (rate: hourlyRate, currency: profile.currency, type: profile.rateType);
}

/// Eine laufende Stempel-Sitzung (Start gedrückt, Ende noch nicht).
class ActivePunch {
  const ActivePunch({
    required this.startedAt,
    this.pausedAt,
    required this.pay,
    required this.category,
    this.company = '',
    this.note = '',
    this.breakSeconds = 0,
  });

  final DateTime startedAt;
  final DateTime? pausedAt;

  /// Abgeschlossene Pausen verschieben nur den Bezugspunkt für die Anzeige.
  /// Eine laufende Pause friert die Arbeitszeit an ihrem Beginn ein.
  DateTime get timerStart => startedAt.add(Duration(seconds:breakSeconds));
  Duration workedAt(DateTime now) => (pausedAt ?? now).difference(timerStart);
  int breaksAt(DateTime now) => breakSeconds + (pausedAt==null?0:now.difference(pausedAt!).inSeconds);

  final PayTerms pay;
  final ShiftCategory category;
  final String company;
  final String note;
  final int breakSeconds;
}

/// Ein abgeschlossener Arbeitszeit-Eintrag.
class ShiftEntry {
  const ShiftEntry({
    required this.id,
    required this.start,
    required this.end,
    required this.category,
    required this.source,
    required this.createdAt,
    required this.pay,
    this.overtimeMinutes = 0,
    this.company = '',
    this.note = '',
    this.breakSeconds = 0,
  });

  final String id;
  final DateTime start;
  final DateTime end;
  final ShiftCategory category;
  final ShiftSource source;
  final DateTime createdAt;
  final PayTerms pay;
  final int overtimeMinutes;

  Duration get worked => end.difference(start)-Duration(seconds:breakSeconds);

  /// Als Überstundenschicht markierte Einträge zählen vollständig.
  /// Bei allen anderen Schichten ist nur der angegebene Anteil gemeint.
  int get recordedOvertime => category == ShiftCategory.overtime
      ? (worked.inSeconds / 60).round()
      : overtimeMinutes;
  final String company;
  final String note;
  final int breakSeconds;

  /// Lokales Datum (Tag des Schichtbeginns) als `YYYY-MM-DD`.
  String get dateIso => toDateIso(start);

  ShiftEntry copyWith({
    DateTime? start,
    DateTime? end,
    ShiftCategory? category,
    int? overtimeMinutes,
    int? breakSeconds,
    String? company,
    String? note,
  }) =>
      ShiftEntry(
        id: id,
        breakSeconds:breakSeconds??this.breakSeconds,
        start: start ?? this.start,
        end: end ?? this.end,
        category: category ?? this.category,
        source: source,
        createdAt: createdAt,
        pay: pay,
        overtimeMinutes: overtimeMinutes ?? this.overtimeMinutes,
        company: company ?? this.company,
        note: note ?? this.note,
      );
}

/// Art der angewandten Rundung (für die lokalisierte Erklärung).
enum RoundingOutcome {
  exact,
  roundedUp,
  roundedDown,
  thresholdUp,
  thresholdDown,
}

/// Ergebnis der Berechnung einer einzelnen Schicht.
class ShiftCalculation {
  const ShiftCalculation({
    required this.rawMinutes,
    required this.roundedMinutes,
    required this.hourlyRate,
    required this.earnings,
    required this.outcome,
    required this.intervalMinutes,
    required this.thresholdMinutes,
  });

  final int rawMinutes;
  final int roundedMinutes;
  final double hourlyRate;
  final double earnings;
  final RoundingOutcome outcome;
  final int intervalMinutes;
  final int thresholdMinutes;

  double get rawHours => rawMinutes / 60;
  double get roundedHours => roundedMinutes / 60;
}

/// Summe über mehrere Schichten.
class PeriodSummary {
  const PeriodSummary({
    required this.shiftCount,
    required this.totalRawMinutes,
    required this.totalRoundedMinutes,
    required this.earningsByGroup,
    required this.overtimeMinutes,
  });

  static const empty = PeriodSummary(
    shiftCount: 0,
    totalRawMinutes: 0,
    totalRoundedMinutes: 0,
    earningsByGroup: {},
    overtimeMinutes: 0,
  );

  final int shiftCount;
  final int totalRawMinutes;
  final int totalRoundedMinutes;
  final Map<PayGroup, double> earningsByGroup;
  int get regularMinutes => totalRawMinutes - overtimeMinutes;
  final int overtimeMinutes;

  double get totalRawHours => totalRawMinutes / 60;
  double get totalRoundedHours => totalRoundedMinutes / 60;
}

/// Lokales Datum `YYYY-MM-DD` (ohne Zeitzonen-Umrechnung auf UTC).
String toDateIso(DateTime date) {
  final y = date.year.toString().padLeft(4, '0');
  final m = date.month.toString().padLeft(2, '0');
  final d = date.day.toString().padLeft(2, '0');
  return '$y-$m-$d';
}

/// Gegenstück zu [toDateIso]. Gibt `null` bei ungültigem Format zurück.
/// Liest drei durch Bindestriche getrennte Zahlen. DateTime gleicht
/// überlaufende Tage und Monate aus. Für eine strenge Datumsprüfung reicht
/// das allein nicht.
DateTime? parseDateIso(String iso) {
  final parts = iso.split('-');
  if (parts.length != 3) return null;
  final y = int.tryParse(parts[0]);
  final m = int.tryParse(parts[1]);
  final d = int.tryParse(parts[2]);
  if (y == null || m == null || d == null) return null;
  return DateTime(y, m, d);
}
