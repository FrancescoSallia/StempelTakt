import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../../core/report_builder.dart';

/// Erzeugt den PDF-Bericht lokal (Paket `pdf`) und übergibt ihn an den
/// Teilen-/Speichern-Dialog des Betriebssystems (Android & iOS, Paket `printing`).
/// Es findet keine Netzwerkübertragung statt.
class PdfReportService {
  static const _navy = PdfColor.fromInt(0xFF0A1D37);

  /// Setzt die bereits übersetzten Berichtsdaten als mehrseitiges PDF. Bei
  /// einem leeren Zeitraum ersetzt ein Hinweis die Schichttabelle.
  Future<Uint8List> build(ReportData report) async {
    // Eingebettete Roboto-Schrift: unterstützt „€“ und Umlaute.
    final regular = pw.Font.ttf(
      await rootBundle.load('assets/fonts/Roboto-Regular.ttf'),
    );
    final bold = pw.Font.ttf(
      await rootBundle.load('assets/fonts/Roboto-Bold.ttf'),
    );
    final logo = pw.MemoryImage(
      (await rootBundle.load('assets/images/logo_full.png')).buffer.asUint8List(),
    );

    final doc = pw.Document(
      title: report.title,
      author: 'StempelTakt',
      theme: pw.ThemeData.withFont(base: regular, bold: bold),
    );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        maxPages: 250,
        margin: const pw.EdgeInsets.all(36),
        header: (_) => pw.Container(
          padding: const pw.EdgeInsets.only(bottom: 8),
          margin: const pw.EdgeInsets.only(bottom: 12),
          decoration: const pw.BoxDecoration(
            border: pw.Border(bottom: pw.BorderSide(color: _navy, width: 2)),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            children: [
              pw.Image(logo, height: 28),
              pw.Text(
                report.title,
                style: pw.TextStyle(fontSize: 10, font: bold),
              ),
            ],
          ),
        ),
        footer: (ctx) => pw.Align(
          alignment: pw.Alignment.centerRight,
          child: pw.Text(
            '${ctx.pageNumber} / ${ctx.pagesCount}',
            style: const pw.TextStyle(fontSize: 9.5, color: PdfColors.grey700),
          ),
        ),
        build: (_) => [
          for (final line in report.metaLines)
            pw.Padding(
              padding: const pw.EdgeInsets.only(bottom: 3),
              child: pw.Text(line, style: const pw.TextStyle(fontSize: 10)),
            ),
          pw.SizedBox(height: 12),
          pw.Text(
            report.summaryTitle,
            style: pw.TextStyle(fontSize: 13, font: bold, color: _navy),
          ),
          pw.SizedBox(height: 4),
          for (final line in report.summaryLines)
            pw.Text(line, style: const pw.TextStyle(fontSize: 10)),
          pw.SizedBox(height: 4),
          pw.Text(
            report.totalLine,
            style: pw.TextStyle(fontSize: 12, font: bold),
          ),
          pw.SizedBox(height: 16),
          pw.Text(
            report.tableTitle,
            style: pw.TextStyle(fontSize: 13, font: bold, color: _navy),
          ),
          pw.SizedBox(height: 6),
          if (report.rows.isEmpty)
            pw.Text(
              report.emptyMessage,
              style: const pw.TextStyle(fontSize: 10),
            )
          else
            pw.TableHelper.fromTextArray(
              headers: report.tableHeader,
              data: report.rows,
              headerStyle: pw.TextStyle(
                font: bold,
                fontSize: 9.5,
                lineSpacing: 2,
                color: PdfColors.white,
              ),
              headerDecoration: const pw.BoxDecoration(color: _navy),
              cellStyle: const pw.TextStyle(fontSize: 9.5, lineSpacing: 2),
              // Die Überstundenüberschrift passt auf Deutsch und Englisch
              // in eine Zeile. Nur die Notiz erhält die übrige Seitenbreite.
              columnWidths: const {
                0: pw.FixedColumnWidth(90),
                1: pw.FixedColumnWidth(83),
                2: pw.FixedColumnWidth(87),
                3: pw.FixedColumnWidth(64),
                4: pw.FixedColumnWidth(79),
                5: pw.FixedColumnWidth(113),
                6: pw.FixedColumnWidth(120),
                7: pw.FlexColumnWidth(),
              },
              // Zentrierte Zahlenblöcke lassen auf beiden Seiten Platz.
              // Überschriften und Werte nutzen dieselben Spaltenachsen.
              headerAlignment: pw.Alignment.centerLeft,
              headerAlignments: const {
                3: pw.Alignment.center,
                4: pw.Alignment.center,
                5: pw.Alignment.center,
                6: pw.Alignment.center,
              },
              cellAlignments: const {
                3: pw.Alignment.topCenter,
                4: pw.Alignment.topCenter,
                5: pw.Alignment.topCenter,
                6: pw.Alignment.topCenter,
              },
              oddRowDecoration: const pw.BoxDecoration(
                color: PdfColor.fromInt(0xFFF4F7FA),
              ),
              border: const pw.TableBorder(
                horizontalInside: pw.BorderSide(color: PdfColors.grey300),
              ),
              cellPadding: const pw.EdgeInsets.symmetric(
                vertical: 8,
                horizontal: 8,
              ),
            ),
        ],
      ),
    );

    return doc.save();
  }

  /// Baut das PDF und öffnet den System-Dialog zum Speichern/Teilen.
  Future<void> shareReport(ReportData report) async {
    final bytes = await build(report);
    await Printing.sharePdf(bytes: bytes, filename: report.fileName, subject: report.title);
  }
}
