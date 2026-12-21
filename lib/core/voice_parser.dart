/// Parser für gesprochene Befehle in Deutsch, Englisch und Italienisch (reine Dart-Logik).
///
/// Beispiele:
/// - „Bitte trage mich für diesen Tag von 09:00 bis 17:00 Uhr ein“
/// - „Gestern von 8 bis 16:15 Uhr Spätschicht“
/// - „Am 12.05.2026 von 10 bis 14:30 eintragen“
/// - "Log me in from 9am to 5pm yesterday"
///
/// Der Parser erkennt alle drei Sprachen unabhängig von der App-Sprache, damit
/// Nutzer auch dann verstanden werden, wenn sie in der anderen Sprache sprechen.
library;

import 'models.dart';
import 'time_calculator.dart';

/// Wie das Datum im Befehl angegeben wurde (für die lokalisierte Rückmeldung).
enum VoiceDateKind { today, yesterday, dayBeforeYesterday, tomorrow, explicit }

/// Grund, warum ein Befehl nicht verstanden wurde.
enum VoiceParseError { emptyInput, noTimeRange, invalidTime, identicalTimes, invalidOvertime }

class VoiceParseResult {
  const VoiceParseResult.success({
    required this.date,
    required this.startHour,
    required this.startMinute,
    required this.endHour,
    required this.endMinute,
    required this.category,
    required this.dateKind,
    this.company = '',
    this.overtimeMinutes = 0,
  })  : error = null,
        success = true;

  const VoiceParseResult.failure(this.error, {required this.date})
      : company = '',
        success = false,
        overtimeMinutes = 0,
        startHour = 9,
        startMinute = 0,
        endHour = 17,
        endMinute = 0,
        category = ShiftCategory.regular,
        dateKind = VoiceDateKind.today;

  final String company;
  final bool success;
  final int overtimeMinutes;
  final VoiceParseError? error;

  /// Datum (nur Tag relevant).
  final DateTime date;
  final int startHour;
  final int startMinute;
  final int endHour;
  final int endMinute;
  final ShiftCategory category;
  final VoiceDateKind dateKind;

  DateTime get start => combineDateAndTime(date, startHour, startMinute);

  /// Endet die Schicht nicht nach dem Start, wird sie auf den Folgetag gelegt.
  DateTime get end => resolveShiftEnd(start, endHour, endMinute);

  String get startHm => _hm(startHour, startMinute);
  String get endHm => _hm(endHour, endMinute);

  static String _hm(int h, int m) =>
      '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';
}

// Eine Uhrzeit: "9", "09:30", "9.30", "9 uhr", "9 uhr 30", "9am", "5:15 pm".
const _time = r'(\d{1,2})(?:[:.](\d{2})|\s*uhr(?:\s*(\d{2}))?)?\s*(a\.?m\.?|p\.?m\.?)?';

final RegExp _rangeRegex = RegExp(
  '$_time\\s*(?:uhr\\s*)?(?:bis|-|–|—|alle|all’|a|to|until|till|through)\\s*$_time',
  caseSensitive: false,
);

final RegExp _isoDateRegex = RegExp(r'\b(\d{4})-(\d{1,2})-(\d{1,2})\b');
final RegExp _dayFirstDateRegex = RegExp(
  r'\b(\d{1,2})[./](\d{1,2})[./](\d{4}|\d{2})?(?!\d)',
);

/// Erstellt aus dem gesprochenen Text einen Schichtvorschlag zur Bestätigung.
/// Relative Angaben beziehen sich auf [now], ohne Datumsangabe gilt heute.
VoiceParseResult parseVoiceCommand(String rawTranscript,
    {DateTime? now, WorkProfile profile = const WorkProfile()}) {
  final reference = now ?? DateTime.now();
  final today = DateTime(reference.year, reference.month, reference.day);
  var text = rawTranscript.trim().toLowerCase();

  if (text.isEmpty) {
    return VoiceParseResult.failure(VoiceParseError.emptyInput, date: today);
  }

  // Längere Namen zuerst entfernen, damit „Nord“ nicht „Nord Logistik“
  // verdeckt und „Nacht“ im Firmennamen keine Nachtschicht auslöst.
  // Bei mehreren Treffern wird in der Vorschau keine Firma vorausgewählt.
  final matches = <String>{};
  final names = [...profile.companies]..sort((a, b) => b.length.compareTo(a.length));
  for (final name in names) {
    if (name.trim().isEmpty) continue;
    final words = name.trim().split(RegExp(r'\s+')).map(RegExp.escape).join(r'\s+');
    final pattern = RegExp(r'(?<![\p{L}\p{N}])' + words + r'(?![\p{L}\p{N}])',
        caseSensitive: false, unicode: true);
    if (pattern.hasMatch(text)) {
      matches.add(name);
      text = text.replaceAll(pattern, ' ');
    }
  }

  // --- 1. Datum ---------------------------------------------------------
  var date = today;
  var dateKind = VoiceDateKind.today;

  final explicit = _extractExplicitDate(text, reference);
  if (explicit != null) {
    date = explicit.date;
    dateKind = VoiceDateKind.explicit;
    // Das Datum vor der Zeitsuche entfernen. Sonst könnte etwa der Teil
    // „05-12“ eines ISO-Datums als eigene Schicht erkannt werden.
    text = text.replaceRange(explicit.start, explicit.end, ' ');
  } else if (RegExp(r'vorgestern|day before yesterday|altro ieri|altroieri').hasMatch(text)) {
    date = today.subtract(const Duration(days: 2));
    dateKind = VoiceDateKind.dayBeforeYesterday;
  } else if (RegExp(r'gestern|yesterday|ieri').hasMatch(text)) {
    date = DateTime(today.year, today.month, today.day - 1);
    dateKind = VoiceDateKind.yesterday;
  } else if (_mentionsTomorrow(text)) {
    date = DateTime(today.year, today.month, today.day + 1);
    dateKind = VoiceDateKind.tomorrow;
  }
  // "heute", "today", "diesen Tag", "this day" → bleibt heute (Standard).

  // --- 2. Zeitspanne ----------------------------------------------------
  // Italienische Spracherkennung schreibt Uhrzeiten teils als Wörter.
  // Nur im Zeitabschnitt umwandeln, damit eigene Schichtnamen intakt bleiben.
  text = text
      .replaceAll("all'", "all’")
      .replaceAllMapped(RegExp(r"\b(dalle|alle|dall['’]|all['’])\s*([a-zé]+)(?![a-zé])"), (match) {
    const hours = [
      'zero',
      'una',
      'due',
      'tre',
      'quattro',
      'cinque',
      'sei',
      'sette',
      'otto',
      'nove',
      'dieci',
      'undici',
      'dodici',
      'tredici',
      'quattordici',
      'quindici',
      'sedici',
      'diciassette',
      'diciotto',
      'diciannove',
      'venti',
      'ventuno',
      'ventidue',
      'ventitré'
    ];
    final hour = hours.indexOf(match[2]!);
    return hour < 0 ? match[0]! : '${match[1]} $hour';
  });
  final match = _rangeRegex.firstMatch(text);
  if (match == null) {
    return VoiceParseResult.failure(VoiceParseError.noTimeRange, date: date);
  }

  // Jede Uhrzeit belegt vier Gruppen im Suchmuster. Die Endzeit beginnt daher
  // bei Gruppe fünf.
  var start = _readTime(match, 1);
  var end = _readTime(match, 5);
  if (start == null || end == null) {
    return VoiceParseResult.failure(VoiceParseError.invalidTime, date: date);
  }

  // "9 am to 5": fehlende Tageshälfte der Endzeit vom Start übernehmen.
  final startHasMeridiem = match.group(4) != null;
  final endHasMeridiem = match.group(8) != null;
  if (startHasMeridiem &&
      !endHasMeridiem &&
      end.hour < 12 &&
      end.totalMinutes <= start.totalMinutes) {
    end = _Hm(end.hour + 12, end.minute);
  }
  // "9 to 5" ohne am/pm: 12-Stunden-Lesart ("9 bis 5" = 9–17 Uhr).
  if (!startHasMeridiem &&
      !endHasMeridiem &&
      start.hour >= 1 &&
      start.hour <= 12 &&
      end.hour >= 1 &&
      end.hour < start.hour &&
      end.hour + 12 <= 23) {
    end = _Hm(end.hour + 12, end.minute);
  }

  if (start.totalMinutes == end.totalMinutes) {
    return VoiceParseResult.failure(VoiceParseError.identicalTimes, date: date);
  }

  // Die Uhrzeiten vor der Suche nach einem Stundenanteil entfernen.
  // Sonst könnte „bis 18 Überstunden“ als Menge von 18 Stunden gelten.
  final rest = text.replaceRange(match.start, match.end, ' ');
  final begin = combineDateAndTime(date, start.hour, start.minute);
  final duration = resolveShiftEnd(begin, end.hour, end.minute).difference(begin).inMinutes;
  final overtime = _readOvertime(rest, duration);
  if (overtime == null) {
    return VoiceParseResult.failure(VoiceParseError.invalidOvertime, date: date);
  }
  final category = _profileCategory(overtime.remaining, profile);
  final minutes = overtime.minutes ?? (category == ShiftCategory.overtime ? duration : 0);
  // Bei einem Teilbetrag die reguläre Schichtart behalten, damit sie nicht
  // fälschlich über die Kategorie vollständig als Überstunden gezählt wird.
  final partial = minutes < duration && category == ShiftCategory.overtime;
  return VoiceParseResult.success(
    company: matches.length == 1 ? matches.single : '',
    overtimeMinutes: minutes,
    date: date,
    startHour: start.hour,
    startMinute: start.minute,
    endHour: end.hour,
    endMinute: end.minute,
    category: partial ? ShiftCategory.regular : category,
    dateKind: dateKind,
  );
}

// ---------------------------------------------------------------------------

/// Ein ausdrücklich genannter Anteil gehört zur Schicht und darf die
/// Kategorie (z. B. Nachtschicht) nicht überschreiben.
({int? minutes, String remaining})? _readOvertime(String text, int duration) {
  const words = {
    'una': '1',
    'uno': '1',
    'due': '2',
    'tre': '3',
    'quattro': '4',
    'cinque': '5',
    'sei': '6',
    'sette': '7',
    'otto': '8',
    'nove': '9',
    'dieci': '10',
    'keine': '0',
    'ohne': '0',
    'no': '0',
    'eine': '1',
    'ein': '1',
    'eins': '1',
    'zwei': '2',
    'drei': '3',
    'vier': '4',
    'fünf': '5',
    'sechs': '6',
    'sieben': '7',
    'acht': '8',
    'neun': '9',
    'zehn': '10',
    'anderthalb': '1.5',
    'eineinhalb': '1.5',
    'one': '1',
    'two': '2',
    'three': '3',
    'four': '4',
    'five': '5',
    'six': '6',
    'seven': '7',
    'eight': '8',
    'nine': '9',
    'ten': '10'
  };
  final normalized = text.replaceAllMapped(RegExp(r'\b[a-zäöüß]+\b'), (m) => words[m[0]] ?? m[0]!);
  const marker = r'(?:überstunden?|ueberstunden?|überstd\.?|overtime|straordinar[io])';
  const quantity =
      r'(-?\d+(?:[.,:]\d+)?)\s*(stunden?|std\.?|h(?:ou)?rs?|hours?|h|minuten?|min\.?|minutes?|minuti|ore|ora)?';
  final match = RegExp(r'(?<![\d.,:-])' +
              quantity +
              r'\s*,?\s*(?:(?:di|davon|von denen|of which|are|as|sind|waren|of|als)\s+)*' +
              marker)
          .firstMatch(normalized) ??
      RegExp(marker + r'\s*[:=]?\s*' + quantity).firstMatch(normalized);
  if (match == null) {
    if (RegExp(r'(di cui|davon|von denen|of which|minus|-\d).*' + marker).hasMatch(normalized)) {
      return null;
    }
    return (minutes: null, remaining: text);
  }
  final value = match[1]!;
  final minutes =
      (match[2] ?? '').startsWith('min') ? int.tryParse(value) : parseOvertime(value, duration);
  if (minutes == null || minutes < 0 || minutes > duration) return null;
  return (minutes: minutes, remaining: normalized.replaceRange(match.start, match.end, ' '));
}

class _Hm {
  const _Hm(this.hour, this.minute);
  final int hour;
  final int minute;
  int get totalMinutes => hour * 60 + minute;
}

/// Liest eine Uhrzeit ab Gruppen-Index [g] (Stunde, Min., Min. nach „Uhr“, am/pm).
_Hm? _readTime(RegExpMatch m, int g) {
  var hour = int.parse(m.group(g)!);
  final minute = int.tryParse(m.group(g + 1) ?? m.group(g + 2) ?? '0') ?? 0;
  final meridiem = m.group(g + 3)?.replaceAll('.', '');

  // Im 12-Stunden-Format ist 12 am Mitternacht und 12 pm bereits Mittag.
  if (meridiem != null) {
    if (hour < 1 || hour > 12) return null;
    if (meridiem == 'pm' && hour < 12) hour += 12;
    if (meridiem == 'am' && hour == 12) hour = 0;
  }
  if (hour > 23 || minute > 59) return null;
  return _Hm(hour, minute);
}

/// Sucht zuerst ein ISO-Datum, dann die deutsche oder italienische Schreibweise. Die
/// Fundstelle erlaubt es, nur das Datum aus dem Befehl zu entfernen.
({DateTime date, int start, int end})? _extractExplicitDate(
  String text,
  DateTime reference,
) {
  final iso = _isoDateRegex.firstMatch(text);
  if (iso != null) {
    final date = _validDate(
      int.parse(iso.group(1)!),
      int.parse(iso.group(2)!),
      int.parse(iso.group(3)!),
    );
    if (date != null) return (date: date, start: iso.start, end: iso.end);
  }
  final de = _dayFirstDateRegex.firstMatch(text);
  if (de != null) {
    final rawYear = de.group(3);
    // Fehlt das Jahr, gilt das Bezugsjahr. Zwei Ziffern stehen für die Jahre
    // 2000 bis 2099.
    final year = rawYear == null
        ? reference.year
        : (rawYear.length == 2 ? 2000 + int.parse(rawYear) : int.parse(rawYear));
    final date = _validDate(
      year,
      int.parse(de.group(2)!),
      int.parse(de.group(1)!),
    );
    if (date != null) return (date: date, start: de.start, end: de.end);
  }
  return null;
}

/// Gültiges Kalenderdatum oder `null` (z. B. 31.02. wird abgelehnt).
DateTime? _validDate(int year, int month, int day) {
  if (month < 1 || month > 12 || day < 1 || day > 31) return null;
  // DateTime verschiebt beispielsweise den 31. Februar in den März. Der
  // Rückvergleich erkennt solche ungültigen Eingaben.
  final date = DateTime(year, month, day);
  return date.month == month && date.day == day ? date : null;
}

/// "morgen" = Folgetag, aber nicht in „Guten Morgen“, „heute Morgen“ o. Ä.
bool _mentionsTomorrow(String text) {
  if (text.contains('tomorrow') || text.contains('domani')) return true;
  final cleaned = text
      .replaceAll(RegExp(r'guten\s+morgen'), ' ')
      .replaceAll(RegExp(r'(heute|gestern)\s+morgen'), ' ');
  return RegExp(r'(^|\s)morgen(\s|$|[,.!?])').hasMatch(cleaned);
}

/// Eigene Bezeichnungen haben Vorrang. Bei überlappenden Namen gewinnt
/// der längste Treffer, damit „Service abends“ vor „Service“ erkannt wird.
ShiftCategory _profileCategory(String text, WorkProfile profile) {
  final custom = profile.categories.where((c) => c.isCustom).toList()
    ..sort((a, b) => b.label.length.compareTo(a.label.length));
  for (final c in custom) {
    final words = RegExp.escape(c.label.toLowerCase());
    if (RegExp('(?:^|[^a-zäöüß0-9])$words(?![a-zäöüß0-9])').hasMatch(text)) return c;
  }
  return profile.available(_detectCategory(text));
}

/// Bei mehreren Treffern gewinnt die erste passende Kategorie. So haben
/// Überstunden Vorrang vor der Tageszeit der Schicht.
ShiftCategory _detectCategory(String text) {
  if (text.contains('straordinar') ||
      text.contains('überstunden') ||
      RegExp(r'\bovertime\b').hasMatch(text)) {
    return ShiftCategory.overtime;
  }
  if (text.contains('mattina') || text.contains('früh') || RegExp(r'\bearly\b').hasMatch(text)) {
    return ShiftCategory.early;
  }
  if (text.contains('pomeriggio') || text.contains('spät') || RegExp(r'\blate\b').hasMatch(text)) {
    return ShiftCategory.late;
  }
  if (text.contains('notte') || text.contains('nacht') || RegExp(r'\bnight\b').hasMatch(text)) {
    return ShiftCategory.night;
  }
  if (text.contains('progetto') ||
      text.contains('projekt') ||
      RegExp(r'\bproject\b').hasMatch(text)) {
    return ShiftCategory.project;
  }
  return ShiftCategory.regular;
}
