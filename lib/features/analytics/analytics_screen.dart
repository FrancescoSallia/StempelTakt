import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../../core/formatters.dart';
import '../../core/models.dart';
import '../../l10n/app_strings.dart';
import '../../core/report_builder.dart';
import '../../core/time_calculator.dart';
import '../../state/providers.dart';
import '../common/widgets.dart';
import '../shifts/shift_editor_sheet.dart';
import 'pdf_report_service.dart';

/// Auswertung für Tag, Woche, Monat, Jahr oder frei wählbaren Zeitraum + PDF-Export.
class AnalyticsScreen extends ConsumerStatefulWidget {
  const AnalyticsScreen({super.key});

  @override
  ConsumerState<AnalyticsScreen> createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends ConsumerState<AnalyticsScreen> {
  String? _company;
  PeriodKind _kind = PeriodKind.month;
  DateTime _anchor = DateTime.now();
  late DateTime _rangeStart = DateTime(
    DateTime.now().year,
    DateTime.now().month,
    1,
  );
  late DateTime _rangeEnd = DateTime.now();
  bool _exporting = false;

  /// Verschiebt die Ansicht um einen Tag, Woche, Monat oder ein Jahr. Der erste Tag
  /// als Anker verhindert, dass etwa der 31. Januar beim Wechsel in den
  /// Februar in den März rutscht.
  void _step(int delta) => setState(() {
        switch (_kind) {
          case PeriodKind.day:
            _anchor = DateTime(_anchor.year, _anchor.month, _anchor.day + delta);
          case PeriodKind.week:
            _anchor = DateTime(_anchor.year, _anchor.month, _anchor.day + 7 * delta);
          case PeriodKind.month:
            _anchor = DateTime(_anchor.year, _anchor.month + delta, 1);
          case PeriodKind.year:
            _anchor = DateTime(_anchor.year + delta, 1, 1);
          case PeriodKind.range:
            break;
        }
      });

  /// Merkt sich den freien Zeitraum getrennt vom einzelnen Bezugsdatum. So
  /// bleibt die Auswahl beim Wechsel zwischen den Ansichten erhalten.
  Future<void> _pick() async {
    if (_kind == PeriodKind.range) {
      final picked = await showDateRangePicker(
        context: context,
        firstDate: DateTime(1),
        lastDate: DateTime(9999, 12, 31),
        initialDateRange: DateTimeRange(start: _rangeStart, end: _rangeEnd),
      );
      if (!mounted || picked == null) return;
      setState(() {
        _rangeStart = picked.start;
        _rangeEnd = picked.end;
      });
    } else {
      final picked = await showDatePicker(
        context: context,
        initialDate: _anchor,
        firstDate: DateTime(1),
        lastDate: DateTime(9999, 12, 31),
      );
      if (mounted && picked != null) setState(() => _anchor = picked);
    }
  }

  /// Erstellt den Bericht aus den gerade angezeigten Schichten. Während der
  /// Erstellung und des Teilens bleibt der Exportknopf gesperrt.
  Future<void> _export(List<ShiftEntry> shifts) async {
    final s = ref.read(stringsProvider);
    final settings = ref.read(currentSettingsProvider);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final report = buildReport(
        s: s,
        lang: settings.language,
        periodLabel: s.reportPeriod(_kind, _anchor, _rangeStart, _rangeEnd),
        shifts: shifts,
        selectedCompany: _company,
        settings: settings,
        generatedAt: DateTime.now(),
      );
      // Das Betriebssystem verwaltet die Ziele im Teilen-Menü. Daher folgt
      // auch die Bestätigung der Gerätesprache. Das PDF bleibt in der App-Sprache.
      final code = View.of(context).platformDispatcher.locale.languageCode;
      final dialogLanguage =
          AppLanguage.values.firstWhere((l) => l.code == code, orElse: () => settings.language);
      final dialog = AppStrings.of(dialogLanguage);
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(dialog.sharePdf),
          content: Text([
            dialog.reportPeriod(_kind, _anchor, _rangeStart, _rangeEnd),
            if (_company != null)
              _company!.isEmpty ? dialog.noCompany : _company!
            else if (shifts.any((shift) => shift.company.isNotEmpty))
              dialog.allCompanies,
            dialog.shiftsCount(shifts.length),
          ].join('\n')),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(dialog.cancel)),
            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(dialog.exportPdf)),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
      setState(() => _exporting = true);
      await PdfReportService().shareReport(report);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(s.pdfFailedMessage)));
    } finally {
      if (mounted && _exporting) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final settings = ref.watch(currentSettingsProvider);
    final all = ref.watch(shiftsProvider).valueOrNull ?? const <ShiftEntry>[];
    final keys = ref.watch(tourKeysProvider);
    final lang = settings.language;

    // Liste, Summen und Export verwenden dieselbe Auswahl, damit eine Schicht
    // in allen drei Ansichten zum selben Zeitraum zählt.
    // Auch archivierte Unternehmen bleiben für frühere Zeiträume erreichbar.
    final companies = {...settings.profile.companies, ...all.map((shift) => shift.company)}
      ..remove('');
    final shifts = filterShiftsByPeriod(
      all,
      company: _company,
      kind: _kind,
      anchor: _anchor,
      rangeStart: _rangeStart,
      rangeEnd: _rangeEnd,
    );
    final exportScope = _company == null
        ? s.allCompanies
        : _company!.isEmpty
            ? s.noCompany
            : _company!;
    final summary = summarizeShifts(shifts, settings.rounding);
    final rates = shifts.map((e) => e.pay).toSet();
    final label = s.periodLabel(_kind, _anchor, _rangeStart, _rangeEnd);
    final isRange = _kind == PeriodKind.range;

    return Scaffold(
      appBar: AppBar(title: Text(s.analyticsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          CompanyPicker(
              companies: companies.toList(),
              value: _company,
              filter: true,
              onChanged: (value) => setState(() => _company = value)),
          Container(
            key: keys.analytics,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    // Bei schmalen Geräten oder großer Schrift umbrochen,
                    // damit auch „Zeitraum“ vollständig lesbar bleibt.
                    Wrap(
                      key: const Key('period-selector'),
                      alignment: WrapAlignment.center,
                      spacing: 6,
                      children: [
                        for (final k in PeriodKind.values)
                          ChoiceChip(
                              label: Text(s.periodKindLabel(k)),
                              showCheckmark: false,
                              selected: k == _kind,
                              onSelected: (_) => setState(() => _kind = k)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        IconButton(
                          tooltip: s.previousPeriod,
                          onPressed: isRange ? null : () => _step(-1),
                          icon: const Icon(Icons.chevron_left),
                        ),
                        Expanded(
                          child: TextButton(
                            key: const Key('period-label'),
                            onPressed: _pick,
                            child: Text(
                              label,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: s.nextPeriod,
                          onPressed: isRange ? null : () => _step(1),
                          icon: const Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: s.analyticsSummaryTitle,
            subtitle: s.shiftsCount(summary.shiftCount),
            child: LayoutBuilder(builder: (context, constraints) {
              // Die Beschriftung darf umbrechen. Bei großer Schrift erhält
              // jede Kennzahl die volle Breite und so viel Höhe wie nötig.
              final twoColumns =
                  constraints.maxWidth >= MediaQuery.textScalerOf(context).scale(260);
              final width = twoColumns ? (constraints.maxWidth - 10) / 2 : constraints.maxWidth;
              final tiles = [
                StatTile(
                  label: s.rawTime,
                  value: formatMinutesAsClock(summary.totalRawMinutes),
                ),
                StatTile(
                  label: s.roundedTime,
                  value: formatHoursDecimal(summary.totalRoundedHours, lang),
                ),
                StatTile(label: s.regularTime, value: formatMinutesAsClock(summary.regularMinutes)),
                StatTile(
                    label: s.overtimeLabel, value: formatMinutesAsClock(summary.overtimeMinutes)),
                for (final amount in s.earningsLines(summary, settings.profile.currency))
                  StatTile(label: s.earnings, value: amount, emphasized: true),
                for (final pay in rates) StatTile(label: s.pdfRate, value: s.payLabel(pay)),
              ];
              return Wrap(spacing: 10, runSpacing: 10, children: [
                for (final tile in tiles) SizedBox(width: width, child: tile),
              ]);
            }),
          ),
          const SizedBox(height: 12),
          Container(
            key: keys.export,
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const Key('export-pdf'),
                onPressed: _exporting ? null : () => _export(shifts),
                icon: _exporting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.picture_as_pdf_outlined),
                label: Text(
                    companies.isEmpty && _company == null
                        ? s.exportPdf
                        : '${s.exportPdf} · $exportScope',
                    textAlign: TextAlign.center),
              ),
            ),
          ),
          const SizedBox(height: 16),
          if (shifts.isEmpty)
            Text(
              s.analyticsNoShifts,
              style: const TextStyle(color: AppColors.muted),
            ),
          for (final shift in shifts)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ShiftTile(
                shift: shift,
                onEdit: () => showShiftEditor(context, shift: shift),
                onDelete: () => confirmAndDeleteShift(context, ref, shift),
              ),
            ),
        ],
      ),
    );
  }
}
