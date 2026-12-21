import 'dart:async';
import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoPicker;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../../core/calendar_grid.dart';
import '../../core/models.dart';
import '../../core/time_calculator.dart';
import '../../state/providers.dart';
import '../common/widgets.dart';
import '../shifts/shift_editor_sheet.dart';

/// Monatskalender: Arbeitstage (gestempelt) sind dunkelblau, Tage ohne Stempelung hell.
class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  late DateTime _month = DateTime(DateTime.now().year, DateTime.now().month);
  DateTime _selected = DateTime.now();

  Timer? _midnight;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: _refreshToday);
    _scheduleMidnight();
  }

  // Lokale Mitternacht statt 24 Stunden, damit auch die Zeitumstellung passt.
  void _scheduleMidnight() {
    _midnight?.cancel();
    final now = DateTime.now();
    _midnight = Timer(DateTime(now.year, now.month, now.day + 1).difference(now), _refreshToday);
  }

  void _refreshToday() {
    setState(() {});
    _scheduleMidnight();
  }

  @override
  void dispose() {
    _midnight?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  void _jump(DateTime date) => setState(() {
        _month = DateTime(date.year, date.month);
        _selected = date;
      });

  /// Beide Räder ändern zunächst nur die Vorschau. Bei kürzeren Monaten
  /// begrenzen wir den gewählten Tag, damit der 31. nicht in den März springt.
  Future<void> _pickMonth() async {
    final s = ref.read(stringsProvider);
    var month = _month.month;
    var year = _month.year;
    final result = await showModalBottomSheet<DateTime>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
          child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(s.pickMonth, style: Theme.of(ctx).textTheme.titleMedium),
                SizedBox(
                    height: MediaQuery.sizeOf(ctx).height * 0.3,
                    child: Row(children: [
                      Expanded(
                          flex: 3,
                          child: _DateWheel(
                              initial: month - 1,
                              count: 12,
                              label: (i) => s.monthName(i + 1),
                              onChanged: (i) => month = i + 1)),
                      Expanded(
                          flex: 2,
                          child: _DateWheel(
                              initial: year - 1,
                              count: 9999,
                              label: (i) => '${i + 1}',
                              onChanged: (i) => year = i + 1)),
                    ])),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  TextButton(onPressed: () => Navigator.pop(ctx), child: Text(s.cancel)),
                  FilledButton(
                      key: const Key('month-confirm'),
                      onPressed: () {
                        final day = _selected.day.clamp(1, DateUtils.getDaysInMonth(year, month));
                        Navigator.pop(ctx, DateTime(year, month, day));
                      },
                      child: Text(s.ok)),
                ]),
              ]))),
    );
    if (mounted && result != null) _jump(result);
  }

  /// Blättert nur im Monatsraster. Die Detailansicht behält den ausgewählten
  /// Tag, bis ein anderer Tag angetippt wird.
  void _shiftMonth(int delta) =>
      setState(() => _month = DateTime(_month.year, _month.month + delta));

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final shifts = ref.watch(shiftsProvider).valueOrNull ?? const <ShiftEntry>[];
    final keys = ref.watch(tourKeysProvider);

    // Das Set enthält jeden Starttag nur einmal. Auch mehrere Schichten am
    // selben Tag ergeben deshalb nur einen Arbeitstag im Monatszähler.
    final worked = workedDateSet(shifts);
    final cells = buildMonthGrid(_month.year, _month.month);
    final todayColor = Theme.of(context).colorScheme.secondaryContainer;
    final todayIso = toDateIso(DateTime.now());
    final selectedIso = toDateIso(_selected);
    final monthPrefix = toDateIso(_month).substring(0, 7);
    final workedInMonth = worked.where((d) => d.startsWith(monthPrefix)).length;
    final dayShifts = filterShiftsByPeriod(
      shifts,
      kind: PeriodKind.day,
      anchor: _selected,
    );

    // Die Füllfarbe zeigt einen Arbeitstag an. Der Rahmen kennzeichnet
    // unabhängig davon die Auswahl oder den heutigen Tag.
    Widget dayCell(DateTime day) {
      final iso = toDateIso(day);
      final isWorked = worked.contains(iso);
      final isToday = iso == todayIso;
      final isSelected = iso == selectedIso;
      final split = isToday && isWorked;
      final number = Text('${day.day}',
          style: TextStyle(
            fontWeight: isWorked || isToday ? FontWeight.w800 : FontWeight.w500,
            color: isWorked ? Colors.white : AppColors.text,
          ));
      return Padding(
        padding: const EdgeInsets.all(3),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => setState(() => _selected = day),
          child: Container(
            key: ValueKey('day-$iso'),
            decoration: BoxDecoration(
              color: isWorked
                  ? AppColors.navy
                  : isToday
                      ? todayColor
                      : Colors.white,
              gradient: split
                  ? LinearGradient(colors: [AppColors.navy, todayColor], stops: const [0.5, 0.5])
                  : null,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppColors.navy : (isToday ? AppColors.muted : AppColors.border),
                width: isSelected || isToday ? 2 : 1,
              ),
            ),
            alignment: Alignment.center,
            // Die Ziffer wechselt an derselben Stelle die Farbe wie der
            // Hintergrund, damit beide Hälften lesbar bleiben.
            child: split
                ? ShaderMask(
                    blendMode: BlendMode.srcIn,
                    shaderCallback: (bounds) => const LinearGradient(
                        colors: [Colors.white, AppColors.navy],
                        stops: [0.5, 0.5]).createShader(bounds),
                    child: number,
                  )
                : number,
          ),
        ),
      );
    }

    Widget legend(Color fill, Color border, String label) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: fill,
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: border, width: 2),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: AppColors.muted),
            ),
          ],
        );

    return Scaffold(
      appBar: AppBar(title: Text(s.calendarTitle), actions: [
        TextButton.icon(
            key: const Key('calendar-today'),
            onPressed: () => _jump(DateTime.now()),
            icon: const Icon(Icons.today_outlined),
            label: Text(s.today)),
      ]),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            key: keys.calendar,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        IconButton(
                          tooltip: s.calendarPrevMonth,
                          onPressed:
                              _month.year == 1 && _month.month == 1 ? null : () => _shiftMonth(-1),
                          icon: const Icon(Icons.chevron_left),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              TextButton.icon(
                                key: const Key('pick-month'),
                                onPressed: _pickMonth,
                                icon: const Icon(Icons.expand_more),
                                label: Text(s.monthYear(_month),
                                    textAlign: TextAlign.center,
                                    style:
                                        const TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
                              ),
                              Text(
                                s.workedDaysInMonth(workedInMonth),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: s.calendarNextMonth,
                          onPressed: _month.year == 9999 && _month.month == 12
                              ? null
                              : () => _shiftMonth(1),
                          icon: const Icon(Icons.chevron_right),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        for (var wd = 1; wd <= 7; wd++)
                          Expanded(
                            child: Center(
                              child: Text(
                                s.weekdayShort(wd),
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.muted,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    GridView.count(
                      crossAxisCount: 7,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [
                        for (final cell in cells)
                          cell.day == null ? const SizedBox.shrink() : dayCell(cell.day!),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 16,
                      runSpacing: 6,
                      children: [
                        legend(AppColors.navy, AppColors.navy, s.legendWorked),
                        legend(Colors.white, AppColors.border, s.legendNoPunch),
                        legend(todayColor, AppColors.muted, s.legendToday),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            s.formatDate(_selected),
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w700, color: AppColors.navy),
          ),
          const SizedBox(height: 8),
          if (dayShifts.isEmpty)
            Text(
              s.calendarNoShifts,
              style: const TextStyle(color: AppColors.muted),
            ),
          for (final shift in dayShifts)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ShiftTile(
                shift: shift,
                onEdit: () => showShiftEditor(context, shift: shift),
                onDelete: () => confirmAndDeleteShift(context, ref, shift),
              ),
            ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            key: const Key('calendar-add'),
            onPressed: () => showShiftEditor(context, initialDate: _selected),
            icon: const Icon(Icons.add),
            label: Text(s.calendarAddForDay),
          ),
        ],
      ),
    );
  }
}

/// Der Controller gehört zum Rad, damit ein erneuter Aufbau des Dialogs
/// die bereits eingestellte Position nicht zurücksetzt.
class _DateWheel extends StatefulWidget {
  const _DateWheel(
      {required this.initial, required this.count, required this.label, required this.onChanged});
  final int initial, count;
  final String Function(int) label;
  final ValueChanged<int> onChanged;
  @override
  State<_DateWheel> createState() => _DateWheelState();
}

class _DateWheelState extends State<_DateWheel> {
  late final controller = FixedExtentScrollController(initialItem: widget.initial);
  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CupertinoPicker.builder(
        scrollController: controller,
        itemExtent: 44,
        childCount: widget.count,
        onSelectedItemChanged: widget.onChanged,
        itemBuilder: (_, i) =>
            Center(child: FittedBox(fit: BoxFit.scaleDown, child: Text(widget.label(i)))),
      );
}
