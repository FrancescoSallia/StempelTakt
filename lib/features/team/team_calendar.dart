import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:printing/printing.dart';

import '../../core/calendar_grid.dart';
import '../../core/formatters.dart';
import '../../core/models.dart';
import '../../core/time_calculator.dart';
import '../../data/team_store.dart';
import '../../data/app_database.dart';
import '../../state/providers.dart';
import 'team_forms.dart';
import 'team_report.dart';
import 'team_list.dart';
import 'team_state.dart';

class TeamCalendar extends ConsumerStatefulWidget {
  const TeamCalendar(this.data, {super.key, this.analytics = false, this.employee});
  final TeamData data;
  final bool analytics;
  final int? employee;
  @override
  ConsumerState<TeamCalendar> createState() => _TeamCalendarState();
}

class _TeamCalendarState extends ConsumerState<TeamCalendar> {
  DateTime day = DateUtils.dateOnly(DateTime.now());
  DateTime? until;
  late int? filter = widget.employee;
  PeriodKind kind = PeriodKind.month;
  TeamReportKind report = TeamReportKind.detail;
  bool exporting = false;

  Future<void> jump() async {
    if (kind == PeriodKind.range) {
      final range = await showDateRangePicker(
        context: context,
        firstDate: DateTime(1900),
        lastDate: DateTime(2200),
      );
      if (mounted && range != null) {
        setState(() {
          day = range.start;
          until = range.end;
        });
      }
    } else {
      final d = await showDatePicker(
        context: context,
        initialDate: day,
        firstDate: DateTime(1900),
        lastDate: DateTime(2200),
      );
      if (mounted && d != null) setState(() => day = d);
    }
  }

  void move(int delta) {
    final next = switch (kind) {
      PeriodKind.year => DateTime(day.year + delta),
      PeriodKind.week => DateTime(day.year, day.month, day.day + 7 * delta),
      PeriodKind.day => DateTime(day.year, day.month, day.day + delta),
      _ => DateTime(day.year, day.month + delta),
    };
    if (next.year >= 1900 && next.year <= 2200) setState(() => day = next);
  }

  Future<void> export(List<TeamWork> rows, String period) async {
    setState(() => exporting = true);
    final s = ref.read(stringsProvider);
    try {
      final config = decodeFields(ref.read(businessProvider).requireValue!.config);
      final bytes = await teamPdf(s, config, widget.data, rows, period, report);
      if (!mounted) return;
      await Printing.sharePdf(bytes: bytes, filename: 'StempelTakt_Team_${toDateIso(day)}.pdf');
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.issue(e))));
    } finally {
      if (mounted) setState(() => exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final data = widget.data;
    final analytics = widget.analytics;
    final bounds = periodBounds(kind, day, day, until ?? day);
    final period = '${s.formatDate(bounds.start)} – ${s.formatDate(bounds.end)}';
    final selected = filter != null && data.byId.containsKey(filter) ? filter : null;
    final days = <int, Set<int>>{};
    final rows = <TeamWork>[];
    for (final w in data.work) {
      if (selected != null && w.row.employee != selected) continue;
      final start = w.start;
      if (analytics) {
        final date = DateTime(start.year, start.month, start.day);
        if (!w.running && !date.isBefore(bounds.start) && !date.isAfter(bounds.end)) rows.add(w);
      } else if (start.month == day.month && start.year == day.year) {
        (days[start.day] ??= {}).add(w.row.employee);
        if (start.day == day.day) rows.add(w);
      }
    }
    if (!analytics) rows.sort((a, b) => a.row.start.compareTo(b.row.start));
    final now = rows.any((w) => w.running)
        ? ref.watch(teamClockProvider).valueOrNull ?? DateTime.now()
        : DateTime.now();
    final showPay = !analytics || report != TeamReportKind.time;
    return TeamList(
      spacing: 12,
      children: [
        if (widget.employee == null)
          DropdownButton<int>(
            value: selected ?? 0,
            isExpanded: true,
            items: [
              DropdownMenuItem(value: 0, child: Text('${s.staff} · ${s.all}')),
              for (final p in data.people) DropdownMenuItem(value: p.id, child: Text(p.label)),
            ],
            onChanged: (v) => setState(() => filter = v == 0 ? null : v),
          ),
        if (analytics)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final k in PeriodKind.values)
                ChoiceChip(
                  label: Text(s.periodKindLabel(k)),
                  selected: k == kind,
                  onSelected: (_) {
                    setState(() {
                      kind = k;
                      until = null;
                    });
                    if (k == PeriodKind.range) jump();
                  },
                ),
            ],
          ),
        Row(
          children: [
            if (kind != PeriodKind.range)
              IconButton(icon: const Icon(Icons.chevron_left), onPressed: () => move(-1)),
            Expanded(
              child: TextButton(
                onPressed: jump,
                child: Text(analytics ? period : s.monthYear(day), textAlign: TextAlign.center),
              ),
            ),
            if (kind != PeriodKind.range)
              IconButton(icon: const Icon(Icons.chevron_right), onPressed: () => move(1)),
          ],
        ),
        Center(
          child: TextButton.icon(
            icon: const Icon(Icons.today),
            label: Text(s.today),
            onPressed: () => setState(() {
              day = DateUtils.dateOnly(DateTime.now());
              until = null;
            }),
          ),
        ),
        if (!analytics) ...[
          Row(
            children: [
              for (var i = 1; i <= 7; i++) Expanded(child: Center(child: Text(s.weekdayShort(i)))),
            ],
          ),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 7,
            mainAxisSpacing: 3,
            crossAxisSpacing: 3,
            mainAxisExtent: 48,
            children: [
              for (final cell in buildMonthGrid(day.year, day.month))
                if (cell.day == null)
                  const SizedBox()
                else
                  dateCell(cell.day!, days[cell.day!.day] ?? {}, now),
            ],
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(s.formatDate(day)),
            trailing: IconButton(
              icon: const Icon(Icons.add),
              tooltip: s.addWork,
              onPressed: () => showTeamForm(context, FormKind.shift, day: day, selected: selected),
            ),
          ),
        ] else ...[
          DropdownButton<TeamReportKind>(
            value: report,
            isExpanded: true,
            items: [
              DropdownMenuItem(
                value: TeamReportKind.detail,
                child: Text(s.tr('Schichten und Lohn', 'Shifts and pay', 'Turni e compensi')),
              ),
              DropdownMenuItem(
                value: TeamReportKind.time,
                child: Text(s.tr('Nur Zeiten', 'Times only', 'Solo orari')),
              ),
              DropdownMenuItem(
                value: TeamReportKind.pay,
                child: Text(s.tr('Lohnübersicht', 'Pay summary', 'Riepilogo compensi')),
              ),
            ],
            onChanged: (v) => setState(() => report = v!),
          ),
          Text(
            s.tr(
              'Nur abgeschlossene Schichten nach Startdatum.',
              'Completed shifts by start date only.',
              'Solo turni conclusi per data di inizio.',
            ),
          ),
          FilledButton.icon(
            onPressed: rows.isEmpty || exporting ? null : () => export(rows, period),
            icon: const Icon(Icons.picture_as_pdf_outlined),
            label: Text(s.exportPdf),
          ),
        ],
        if (rows.isEmpty)
          Text(s.calendarNoShifts)
        else
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                teamTotals(s, rows, now.millisecondsSinceEpoch, pay: showPay),
                style: const TextStyle(height: 1.55),
              ),
            ),
          ),
        for (final w in rows) workTile(w, now, showPay),
      ],
    );
  }

  Widget dateCell(DateTime date, Set<int> people, DateTime now) {
    final selected = DateUtils.isSameDay(date, day);
    return InkWell(
      onTap: () => setState(() => day = date),
      child: Container(
        decoration: BoxDecoration(
          color: DateUtils.isSameDay(date, now) ? const Color(0xffdaebff) : Colors.white,
          borderRadius: BorderRadius.circular(9),
          border: selected ? Border.all(color: const Color(0xff0a1d37), width: 2) : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('${date.day}'),
            FittedBox(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (final id in people.take(3))
                    Icon(Icons.circle, size: 8, color: employeeColor(widget.data.byId[id]!)),
                  if (people.length > 3)
                    Text('+${people.length - 3}', style: const TextStyle(fontSize: 10)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Die Chronik zeigt den Stand vor jeder Korrektur. Das reine Starten,
  /// Pausieren und Stoppen zählt nicht als manuelle Änderung.
  Future<void> history(TeamWork work) async {
    final s = ref.read(stringsProvider);
    final versions = await ref.read(teamStoreProvider).changes(work.row.id);
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        scrollable: true,
        title: Text(s.tr('Vorherige Fassungen', 'Previous versions', 'Versioni precedenti')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final v in versions)
              Builder(
                builder: (_) {
                  final previous = decodeFields(v.previous);
                  final row = TeamShiftRow.fromJson(previous['shift']);
                  final old = TeamWork(row, [
                    for (final r in previous['breaks']) (start: r[0] as int, end: r[1] as int?),
                  ]);
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(s.formatDateTime(DateTime.fromMillisecondsSinceEpoch(v.changed))),
                    subtitle: Text(
                      [
                        '${s.formatDateTime(old.start)} – ${s.formatDateTime(old.end!)}',
                        s.categoryLabel(ShiftCategory.fromStorage(row.category)),
                        teamTotals(s, [old], 0),
                        row.note,
                      ].join('\n'),
                    ),
                  );
                },
              ),
          ],
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('OK'))],
      ),
    );
  }

  /// Alle Balken beziehen sich auf dieselbe 24-Stunden-Achse. Eine
  /// Nachtschicht endet im Diagramm am Rand, im Text steht das volle Ende.
  Widget workTile(TeamWork w, DateTime now, bool showPay) {
    final s = ref.watch(stringsProvider);
    final p = widget.data.byId[w.row.employee]!;
    final calc = w.calculate(now.millisecondsSinceEpoch);
    final end = w.end ?? now;
    final a = w.start.hour * 60 + w.start.minute;
    final b = DateUtils.isSameDay(w.start, end) ? end.hour * 60 + end.minute : 1440;
    return Card(
      shape: employeeBorder(p),
      child: ListTile(
        minVerticalPadding: 16,
        onTap: w.running ? null : () => showTeamForm(context, FormKind.shift, edit: w),
        title: Text(p.label),
        subtitle: Column(
          spacing: 6,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${s.formatDateTime(w.start)} – ${w.running ? (w.paused ? s.pause : s.active) : s.formatDateTime(end)}',
            ),
            if (!widget.analytics)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    if (a > 0) Spacer(flex: a),
                    Expanded(
                      flex: (b - a).clamp(1, 1440),
                      child: Container(height: 6, color: employeeColor(p)),
                    ),
                    if (b < 1440) Spacer(flex: 1440 - b),
                  ],
                ),
              ),
            Text(
              '${s.categoryLabel(ShiftCategory.fromStorage(w.row.category))} · ${formatMinutesAsClock(calc.rawMinutes)} · ${s.pause} ${formatMinutesAsClock((w.restMs(now.millisecondsSinceEpoch) / 60000).round())}',
            ),
            if (showPay && w.rate != null)
              Text(
                '${formatMinutesAsClock(calc.roundedMinutes)} · ${formatCurrency(calc.earnings, s.language, w.currency)}',
              ),
            if (w.row.note.isNotEmpty) Text(w.row.note),
            if (w.row.overtime > 0)
              Text('${s.overtimeLabel} · ${formatMinutesAsClock(w.row.overtime)}'),
            if (widget.data.corrected.contains(w.row.id))
              TextButton.icon(
                icon: const Icon(Icons.history),
                onPressed: () => history(w),
                label: Text(s.tr('Änderungen', 'Changes', 'Modifiche')),
              ),
          ],
        ),
      ),
    );
  }
}
