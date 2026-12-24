/// Rundung, Verdienstberechnung, Zeitraum-Filter (reine Dart-Logik).
library;

import 'models.dart';

/// Rundet gearbeitete Minuten gemäß [rounding].
///
/// Beispiel: 75 Min., Intervall 30, Schwelle 15 → Rest 15 ≥ 15 → 90 Min. (1,50 h).
({int minutes, RoundingOutcome outcome}) roundWorkedMinutes(
  int rawMinutes,
  RoundingSettings rounding,
) {
  final safe = rawMinutes < 0 ? 0 : rawMinutes;
  if (rounding.mode == RoundingMode.none || safe == 0) {
    return (minutes: safe, outcome: RoundingOutcome.exact);
  }

  final interval = rounding.intervalMinutes < 1 ? 1 : rounding.intervalMinutes;
  // Nur der Rest des letzten Zeitblocks entscheidet, ob ein weiterer Block
  // angerechnet wird. Die Schwelle gilt bereits bei Gleichheit.
  final fullBlocks = safe ~/ interval;
  final remainder = safe % interval;

  switch (rounding.mode) {
    case RoundingMode.up:
      return (
        minutes: remainder == 0 ? safe : (fullBlocks + 1) * interval,
        outcome: RoundingOutcome.roundedUp,
      );
    case RoundingMode.down:
      return (
        minutes: fullBlocks * interval,
        outcome: RoundingOutcome.roundedDown,
      );
    case RoundingMode.threshold:
      final threshold = rounding.thresholdMinutes.clamp(1, interval);
      if (remainder >= threshold) {
        return (
          minutes: (fullBlocks + 1) * interval,
          outcome: RoundingOutcome.thresholdUp,
        );
      }
      return (
        minutes: fullBlocks * interval,
        outcome: RoundingOutcome.thresholdDown,
      );
    case RoundingMode.none:
      return (minutes: safe, outcome: RoundingOutcome.exact);
  }
}

/// Rechnet in der kleinsten Einheit der Währung, z. B. Cent oder ganzen
/// Yen. Die Rundung erfolgt pro Schicht, damit alle Einzelposten zur Summe passen.
int earningsInMinorUnits(int roundedMinutes, double hourlyRate,
    [AppCurrency currency = AppCurrency.eur]) {
  // Erst den Stundensatz als ganze Einheiten darstellen. Sonst kann etwa
  // 1,13 × 100 knapp unter 113 liegen und eine halbe Stunde zu wenig ergeben.
  final rate = ((hourlyRate < 0 ? 0 : hourlyRate) * currency.scale).round();
  return (roundedMinutes * rate / 60).round();
}

/// Berechnet Dauer, gerundete Zeit und anteiligen Verdienst einer Schicht.
ShiftCalculation calculateShift(
  DateTime start,
  DateTime end,
  double hourlyRate,
  RoundingSettings rounding, {
  AppCurrency currency = AppCurrency.eur,
}) {
  final diff = end.difference(start).inSeconds;
  // Auf ganze Minuten runden (30 s und mehr zählen als volle Minute).
  final rawMinutes = diff <= 0 ? 0 : (diff / 60).round();
  // Die Intervallregel greift erst nach der Sekundenrundung. Dadurch kann
  // schon eine halbe Minute die Schwelle erreichen.
  final rounded = roundWorkedMinutes(rawMinutes, rounding);
  final safeRate = hourlyRate < 0 ? 0.0 : hourlyRate;

  return ShiftCalculation(
    rawMinutes: rawMinutes,
    roundedMinutes: rounded.minutes,
    hourlyRate: safeRate,
    earnings: earningsInMinorUnits(rounded.minutes, safeRate, currency) / currency.scale,
    outcome: rounded.outcome,
    intervalMinutes: rounding.intervalMinutes,
    thresholdMinutes: rounding.thresholdMinutes,
  );
}

/// Alle Ansichten greifen für bestehende Schichten auf dieselben
/// gespeicherten Konditionen zurück. Die Rundungsregel bleibt einstellbar.
ShiftCalculation calculateEntry(ShiftEntry shift, RoundingSettings rounding) =>
    calculateShift(shift.start, shift.end.subtract(Duration(seconds:shift.breakSeconds)), shift.pay.rate, rounding, currency: shift.pay.currency);

/// Arbeitszeit und Überstunden sind über alle Schichten vergleichbar.
/// Geldbeträge dagegen nur je Währung und Brutto-/Netto-Kennzeichnung addieren.
PeriodSummary summarizeShifts(Iterable<ShiftEntry> shifts, RoundingSettings rounding) {
  var count = 0, raw = 0, rounded = 0, overtime = 0;
  final totals = <PayGroup, int>{};
  for (final shift in shifts) {
    final calc = calculateEntry(shift, rounding);
    final group = (currency: shift.pay.currency, type: shift.pay.type);
    count++;
    raw += calc.rawMinutes;
    rounded += calc.roundedMinutes;
    overtime += shift.recordedOvertime;
    totals[group] = (totals[group] ?? 0) + (calc.earnings * group.currency.scale).round();
  }
  return PeriodSummary(
      shiftCount: count,
      totalRawMinutes: raw,
      totalRoundedMinutes: rounded,
      overtimeMinutes: overtime,
      earningsByGroup: totals.map((key, value) => MapEntry(key, value / key.currency.scale)));
}

/// „1:30“ und „1,5“ stehen beide für 90 Minuten. Ein leerer Eintrag
/// bedeutet keine Überstunden. Die Schichtdauer begrenzt den Anteil.
int? parseOvertime(String input, int duration) {
  final text = input.trim();
  if (text.isEmpty) return 0;
  final clock = RegExp(r'^(\d{1,5}):([0-5]\d)$').firstMatch(text);
  final int minutes;
  if (clock != null) {
    minutes = int.parse(clock[1]!) * 60 + int.parse(clock[2]!);
  } else {
    if (!RegExp(r'^\d{1,5}([.,]\d{1,3})?$').hasMatch(text)) return null;
    minutes = (double.parse(text.replaceAll(',', '.')) * 60).round();
  }
  return minutes <= duration ? minutes : null;
}

/// Gemeinsame Kalendergrenzen für Liste und PDF. Eine Berichtswoche umfasst
/// auch freie Tage und bleibt bei Zeitumstellungen von Montag bis Sonntag.
({DateTime start, DateTime end}) periodBounds(
    PeriodKind kind, DateTime anchor, DateTime? rangeStart, DateTime? rangeEnd) {
  final y = anchor.year, m = anchor.month, d = anchor.day;
  switch (kind) {
    case PeriodKind.day:
      return (start: DateTime(y, m, d), end: DateTime(y, m, d));
    case PeriodKind.week:
      final monday = d - anchor.weekday + 1;
      return (start: DateTime(y, m, monday), end: DateTime(y, m, monday + 6));
    case PeriodKind.month:
      return (start: DateTime(y, m), end: DateTime(y, m + 1, 0));
    case PeriodKind.year:
      return (start: DateTime(y), end: DateTime(y, 12, 31));
    case PeriodKind.range:
      final a = rangeStart ?? anchor, b = rangeEnd ?? anchor;
      return a.isAfter(b) ? (start: b, end: a) : (start: a, end: b);
  }
}

/// Beide Grenztage zählen mit. Nachtschichten gehören zum Tag des Beginns.
List<ShiftEntry> filterShiftsByPeriod(
  Iterable<ShiftEntry> shifts, {
  required PeriodKind kind,
  required DateTime anchor,
  DateTime? rangeStart,
  String? company,
  DateTime? rangeEnd,
}) {
  final bounds = periodBounds(kind, anchor, rangeStart, rangeEnd);
  final from = toDateIso(bounds.start), to = toDateIso(bounds.end);
  bool matches(ShiftEntry shift) {
    // null umfasst alle Firmen, ein leerer Name nur nicht zugeordnete Zeiten.
    if (company != null && shift.company != company) return false;
    final day = shift.dateIso;
    return day.compareTo(from) >= 0 && day.compareTo(to) <= 0;
  }

  return shifts.where(matches).toList()..sort((a, b) => b.start.compareTo(a.start));
}

/// Verbindet ein Datum mit Uhrzeit.
DateTime combineDateAndTime(DateTime date, int hour, int minute) =>
    DateTime(date.year, date.month, date.day, hour, minute);

/// Bestimmt das Schichtende: Liegt die Endzeit nicht nach dem Start, endet die
/// Schicht am Folgetag (z. B. Nachtschicht 22:00 → 06:00).
DateTime resolveShiftEnd(DateTime start, int endHour, int endMinute) {
  final sameDay = combineDateAndTime(start, endHour, endMinute);
  if (sameDay.isAfter(start)) return sameDay;
  // Der nächste Kalendertag erhält die gewählte Ortszeit. Bei einer
  // Zeitumstellung könnten 24 zusätzliche Stunden eine andere Uhrzeit
  // ergeben.
  return DateTime(start.year, start.month, start.day + 1, endHour, endMinute);
}
