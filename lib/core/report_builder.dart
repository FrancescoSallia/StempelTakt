/// Baut aus Schichten ein plattformunabhängiges Berichtsmodell (für den PDF-Export).
///
/// Die eigentliche PDF-Erzeugung (Paket `pdf`) liegt in
/// `lib/features/analytics/pdf_report_service.dart` und rendert nur noch dieses Modell.
library;

import '../l10n/app_strings.dart';
import 'formatters.dart';
import 'models.dart';
import 'time_calculator.dart';

class ReportData {
  const ReportData({
    required this.title,
    required this.metaLines,
    required this.summaryTitle,
    required this.summaryLines,
    required this.totalLine,
    required this.tableTitle,
    required this.tableHeader,
    required this.rows,
    required this.emptyMessage,
    required this.fileName,
  });

  final String title;
  final List<String> metaLines;
  final String summaryTitle;
  final List<String> summaryLines;
  final String totalLine;
  final String tableTitle;
  final List<String> tableHeader;
  final List<List<String>> rows;
  final String emptyMessage;
  final String fileName;
}

/// Bereitet die bereits gefilterten Schichten für den PDF-Export auf.
/// Der Stundensatz gehört zur jeweiligen Schicht. Die Summen trennen Währungen
/// und Kennzeichnungen, auch bei einem Profilwechsel mitten im Zeitraum.
ReportData buildReport({
  required AppStrings s,
  required AppLanguage lang,
  required String periodLabel,
  required List<ShiftEntry> shifts,
  required AppSettings settings,
  required DateTime generatedAt,
  String? selectedCompany,
}) {
  final summary = summarizeShifts(shifts, settings.rounding);
  final rates = shifts.map((shift) => shift.pay).toSet();
  // Im Bericht chronologisch aufsteigend – besser lesbar als „neueste zuerst“.
  final ordered = [...shifts]..sort((a, b) => a.start.compareTo(b.start));

  // In einem Einzelbericht genügt der Name im Kopf. Bei gemischten
  // Berichten steht er direkt unter der Schichtart, ohne die Tabelle
  // durch eine weitere Spalte zu verengen.
  final companies = shifts.map((shift) => shift.company).toSet();
  final mixed = companies.length > 1;
  final company = companies.isEmpty ? selectedCompany ?? '' : (mixed ? '' : companies.single);
  final safeName = company.replaceAll(RegExp(r'[^\p{L}\p{N}_-]+', unicode: true), '_');
  final suffix = safeName.isEmpty ? '' : '_${String.fromCharCodes(safeName.runes.take(40))}';
  final rows = <List<String>>[
    for (final shift in ordered)
      () {
        final calc = calculateEntry(shift, settings.rounding);
        return [
          s.formatDate(shift.start),
          '${formatTimeHm(shift.start)} – ${formatTimeHm(shift.end)}',
          if (mixed)
            '${s.categoryLabel(shift.category)}\n${shift.company.isEmpty ? s.noCompany : shift.company}'
          else
            s.categoryLabel(shift.category),
          formatHoursDecimal(calc.roundedHours, lang),
          formatCurrency(calc.earnings, lang, shift.pay.currency),
          s.payLabel(shift.pay),
          formatMinutesAsClock(shift.recordedOvertime),
          [if(shift.breakSeconds>0) '${s.pause} · ${formatElapsed(Duration(seconds:shift.breakSeconds))}',if(shift.note.trim().isNotEmpty)shift.note.trim()].join('\n'),
        ];
      }(),
  ];

  final profile = settings.profile;
  final stamp = toDateIso(generatedAt);
  return ReportData(
    title: s.pdfTitle,
    metaLines: [
      if (company.isNotEmpty) '${s.companyLabel}: $company',
      if (mixed) '${s.companyLabel}: ${s.allCompanies}',
      if (selectedCompany == '' && !mixed && company.isEmpty) '${s.companyLabel}: ${s.noCompany}',
      if (profile.name.trim().isNotEmpty)
        '${lang == AppLanguage.it ? 'Nome' : 'Name'}: ${profile.name.trim()}',
      '${s.pdfPeriod}: $periodLabel',
      '${s.pdfCreated}: ${s.formatDateTime(generatedAt)}',
      if (rates.length == 1)
        '${s.pdfRate} (${rates.single.currency.code}): ${s.payLabel(rates.single)}',
      '${s.pdfRounding}: ${s.pdfRoundingDescription(settings.rounding)}',
    ],
    summaryTitle: s.pdfSummary,
    summaryLines: [
      '${s.shiftsCount(summary.shiftCount)}   |   ${s.rawTime}: ${formatMinutesAsClock(summary.totalRawMinutes)}   |   '
          '${s.roundedTime}: ${formatHoursDecimal(summary.totalRoundedHours, lang)}',
      '${s.regularTime}: ${formatMinutesAsClock(summary.regularMinutes)}   |   ${s.overtimeLabel}: ${formatMinutesAsClock(summary.overtimeMinutes)}',
    ],
    totalLine: '${s.pdfTotalEarnings}: ${s.earningsLines(summary, profile.currency).join("  |  ")}',
    tableTitle: s.pdfShifts,
    tableHeader: [
      s.pdfColDate,
      s.pdfColTime,
      mixed ? '${s.pdfColCategory}\n${s.companyLabel}' : s.pdfColCategory,
      s.pdfColHours,
      s.pdfColEarnings,
      s.pdfRate,
      s.overtimeLabel,
      s.pdfColNote,
    ],
    rows: rows,
    emptyMessage: s.pdfEmpty,
    fileName: 'StempelTakt_${s.pdfFilePrefix}_$stamp$suffix.pdf',
  );
}
