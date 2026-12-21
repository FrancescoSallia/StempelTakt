import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../../core/formatters.dart';
import '../../core/models.dart';
import '../../core/time_calculator.dart';
import '../../data/team_store.dart';
import '../../l10n/app_strings.dart';
import 'team_state.dart';

enum TeamReportKind { detail, time, pay }

/// In ganzen Währungseinheiten der kleinsten Stückelung addieren. Auch
/// bei gleicher Währung dürfen Netto und Brutto nie in einer Summe landen.
String teamTotals(AppStrings s, Iterable<TeamWork> work, int now, {bool pay = true}) {
  var raw = 0, rounded = 0, extra = 0, unpaid = 0, missing = 0;
  final totals = <(AppCurrency, RateType), int>{};
  for (final w in work) {
    final c = w.calculate(now);
    raw += c.rawMinutes;
    rounded += c.roundedMinutes;
    extra += w.row.overtime;
    unpaid += w.restMs(now);
    if (!pay) continue;
    if (w.rate == null) {
      missing++;
      continue;
    }
    final key = (w.currency, w.type);
    totals[key] = (totals[key] ?? 0) + earningsInMinorUnits(c.roundedMinutes, w.rate!, w.currency);
  }
  return [
    '${s.rawTime} ${formatMinutesAsClock(raw)} · ${s.pause} ${formatMinutesAsClock((unpaid / 60000).round())}',
    '${s.roundedTime} ${formatMinutesAsClock(rounded)} · ${s.overtimeLabel} ${formatMinutesAsClock(extra)}',
    for (final entry in totals.entries)
      '${s.rateTypeLabel(entry.key.$2)} · ${formatNumber(entry.value / entry.key.$1.scale, s.language, decimals: entry.key.$1.decimals)} ${entry.key.$1.code}',
    if (missing > 0) '${s.tr("Ohne Satz", "Without rate", "Senza tariffa")} · $missing',
  ].join('\n');
}

Future<Uint8List> teamPdf(
  AppStrings s,
  Fields config,
  TeamData data,
  List<TeamWork> work,
  String period,
  TeamReportKind kind,
) async {
  final normal = pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Regular.ttf'));
  final bold = pw.Font.ttf(await rootBundle.load('assets/fonts/Roboto-Bold.ttf'));
  final logo = pw.MemoryImage(
    (await rootBundle.load('assets/images/logo_full.png')).buffer.asUint8List(),
  );
  final pdf = pw.Document(
    theme: pw.ThemeData.withFont(base: normal, bold: bold),
  );
  const navy = PdfColor.fromInt(0xff0a1d37);
  final paid = kind != TeamReportKind.time;
  final rows = work.where((w) => !w.running).toList();
  final summary = kind == TeamReportKind.pay;
  final headers = summary
      ? [s.staff, s.navAnalytics]
      : [
          s.staff,
          s.pdfColDate,
          s.editorCategory,
          s.pause,
          s.rawTime,
          s.roundedTime,
          s.overtimeLabel,
          if (paid) s.rateLabel,
          if (paid) s.earnings,
          s.pdfColNote,
        ];
  final cells = <List<String>>[];
  if (summary) {
    for (final id in rows.map((w) => w.row.employee).toSet()) {
      cells.add([data.byId[id]!.label, teamTotals(s, rows.where((w) => w.row.employee == id), 0)]);
    }
  } else {
    for (final w in rows) {
      final calc = w.calculate(0);
      cells.add([
        data.byId[w.row.employee]!.label,
        '${s.formatDateTime(w.start)}\n${s.formatDateTime(w.end!)}',
        s.categoryLabel(ShiftCategory.fromStorage(w.row.category)),
        formatMinutesAsClock((w.restMs(0) / 60000).round()),
        formatMinutesAsClock(calc.rawMinutes),
        formatMinutesAsClock(calc.roundedMinutes),
        formatMinutesAsClock(w.row.overtime),
        if (paid)
          w.rate == null ? '—' : s.payLabel((rate: w.rate!, currency: w.currency, type: w.type)),
        if (paid) w.rate == null ? '—' : formatCurrency(calc.earnings, s.language, w.currency),
        w.row.note,
      ]);
    }
  }
  final widths = summary ? [2, 5] : [13, 14, 10, 7, 9, 10, 11, if (paid) 10, if (paid) 10, 14];
  pdf.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4.landscape,
      margin: const pw.EdgeInsets.all(30),
      maxPages: 500,
      header: (_) => pw.Padding(
        padding: const pw.EdgeInsets.only(bottom: 16),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Image(logo, height: 28),
            pw.Expanded(
              child: pw.Text(
                [
                  config['name'],
                  config['owner'],
                  period,
                ].whereType<String>().where((e) => e.isNotEmpty).join('   ·   '),
                textAlign: pw.TextAlign.right,
                style: pw.TextStyle(font: bold, color: navy, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
      footer: (c) => pw.Align(
        alignment: pw.Alignment.centerRight,
        child: pw.Text('${c.pageNumber} / ${c.pagesCount}'),
      ),
      build: (_) => [
        pw.Text(
          teamTotals(s, rows, 0, pay: paid),
          style: pw.TextStyle(font: bold, fontSize: 11, lineSpacing: 3),
        ),
        pw.SizedBox(height: 14),
        pw.TableHelper.fromTextArray(
          headers: headers,
          data: cells,
          columnWidths: {
            for (var i = 0; i < widths.length; i++) i: pw.FlexColumnWidth(widths[i].toDouble()),
          },
          headerStyle: pw.TextStyle(font: bold, fontSize: 9, color: PdfColors.white),
          headerDecoration: const pw.BoxDecoration(color: navy),
          cellStyle: const pw.TextStyle(fontSize: 9, lineSpacing: 2),
          cellPadding: const pw.EdgeInsets.symmetric(horizontal: 5, vertical: 9),
          oddRowDecoration: const pw.BoxDecoration(color: PdfColors.blueGrey50),
          border: null,
        ),
      ],
    ),
  );
  return pdf.save();
}
