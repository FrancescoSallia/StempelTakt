/// Monatsraster für die Kalenderansicht (Woche beginnt am Montag).
library;

import 'models.dart';

/// Eine Zelle im Monatsraster. `day == null` bedeutet Leerfeld.
class CalendarCell {
  const CalendarCell(this.day);
  final DateTime? day;
}

/// Baut das Raster: führende Leerfelder + alle Tage des Monats.
List<CalendarCell> buildMonthGrid(int year, int month) {
  final first = DateTime(year, month, 1);
  // Tag null des Folgemonats ist der letzte Tag dieses Monats. Das
  // berücksichtigt auch Schaltjahre und den Jahreswechsel.
  final daysInMonth = DateTime(year, month + 1, 0).day;
  final leading = first.weekday - 1; // Montag = 0 … Sonntag = 6
  return [
    for (var i = 0; i < leading; i++) const CalendarCell(null),
    for (var d = 1; d <= daysInMonth; d++)
      CalendarCell(DateTime(year, month, d)),
  ];
}

/// Alle Tage (`YYYY-MM-DD`), an denen mindestens eine Schicht existiert.
Set<String> workedDateSet(Iterable<ShiftEntry> shifts) => {
  for (final s in shifts) s.dateIso,
};
