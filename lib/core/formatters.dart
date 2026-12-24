/// Sprachabhängige Zahlen-/Datumsformatierung ohne externe Pakete.
///
/// Bewusst von Hand implementiert, damit die Logik reines Dart bleibt und sich
/// ohne Flutter testen lässt. Für Geldbeträge und Stunden reicht das aus.
library;

import 'models.dart';

/// Setzt Tausendertrennzeichen anhand der verbleibenden Ziffern. So darf die
/// erste Gruppe auch nur eine oder zwei Stellen haben.
String _group(String digits, String separator) {
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(separator);
    buffer.write(digits[i]);
  }
  return buffer.toString();
}

/// Formatiert [value] mit [decimals] Nachkommastellen und Tausendertrennung.
String formatNumber(
  double value,
  AppLanguage lang, {
  int decimals = 2,
  bool grouping = true,
}) {
  final negative = value < 0;
  final factor = _pow10(decimals);
  // Vor dem Aufteilen runden, damit ein Übertrag aus den Nachkommastellen im
  // ganzzahligen Teil ankommt.
  final scaled = (value.abs() * factor).round();
  final intPart = (scaled ~/ factor).toString();
  final fracPart = decimals == 0 ? '' : (scaled % factor).toString().padLeft(decimals, '0');

  final groupSep = lang != AppLanguage.en ? '.' : ',';
  final decimalSep = lang != AppLanguage.en ? ',' : '.';

  final grouped = grouping ? _group(intPart, groupSep) : intPart;
  final body = decimals == 0 ? grouped : '$grouped$decimalSep$fracPart';
  return negative && scaled != 0 ? '-$body' : body;
}

int _pow10(int n) {
  var r = 1;
  for (var i = 0; i < n; i++) {
    r *= 10;
  }
  return r;
}

/// Eindeutige Währungskürzel vermeiden Verwechslungen zwischen Dollararten.
/// Die Sprache bestimmt die Trennzeichen unabhängig von der Währung.
String formatCurrency(double value, AppLanguage lang, [AppCurrency currency = AppCurrency.eur]) {
  final number = formatNumber(value, lang, decimals: currency.decimals);
  final unit = switch (currency) {
    AppCurrency.eur => '€',
    AppCurrency.usd => r'$',
    AppCurrency.gbp => '£',
    _ => currency.code,
  };
  if (lang != AppLanguage.en) return '$number $unit';
  return unit.length == 1 ? '$unit$number' : '$unit $number';
}

/// `1,50 h` bzw. `1.50 h`
String formatHoursDecimal(double hours, AppLanguage lang) => '${formatNumber(hours, lang)} h';

/// `1:05 h`
String formatMinutesAsClock(int totalMinutes) {
  final safe = totalMinutes < 0 ? 0 : totalMinutes;
  return '${safe ~/ 60}:${(safe % 60).toString().padLeft(2, '0')} h';
}

/// `09:05` (24-Stunden-Anzeige in beiden Sprachen).
String formatTimeHm(DateTime time) =>
    '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

/// Wandelt eine Nutzereingabe wie `15,5` oder `15.50` in eine Zahl um.
double? parseLocalizedDecimal(String input) {
  var s = input.trim().replaceAll(RegExp(r'[€\s]'), '');
  if (s.isEmpty) return null;
  // Ein einzelner Punkt oder ein einzelnes Komma gilt unabhängig von der
  // App-Sprache als Dezimalzeichen.
  final lastComma = s.lastIndexOf(',');
  final lastDot = s.lastIndexOf('.');
  if (lastComma >= 0 && lastDot >= 0) {
    // Das rechte Zeichen ist das Dezimaltrennzeichen, das andere die Gruppierung.
    final decimalSep = lastComma > lastDot ? ',' : '.';
    final groupSep = decimalSep == ',' ? '.' : ',';
    s = s.replaceAll(groupSep, '').replaceAll(decimalSep, '.');
  } else {
    s = s.replaceAll(',', '.');
  }
  return double.tryParse(s);
}

String formatElapsed(Duration duration) {
 final safe=duration.isNegative?Duration.zero:duration;
 String two(int n)=>n.toString().padLeft(2,'0');
 return '${two(safe.inHours)}:${two(safe.inMinutes%60)}:${two(safe.inSeconds%60)}';
}
