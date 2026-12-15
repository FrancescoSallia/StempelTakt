import 'package:flutter/material.dart';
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

  /// Blättert nur im Monatsraster. Die Detailansicht behält den ausgewählten
  /// Tag, bis ein anderer Tag angetippt wird.
  void _shiftMonth(int delta) =>
      setState(() => _month = DateTime(_month.year, _month.month + delta));

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final shifts =
        ref.watch(shiftsProvider).valueOrNull ?? const <ShiftEntry>[];
    final keys = ref.watch(tourKeysProvider);

    // Das Set enthält jeden Starttag nur einmal. Auch mehrere Schichten am
    // selben Tag ergeben deshalb nur einen Arbeitstag im Monatszähler.
    final worked = workedDateSet(shifts);
    final cells = buildMonthGrid(_month.year, _month.month);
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
      return Padding(
        padding: const EdgeInsets.all(3),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => setState(() => _selected = day),
          child: Container(
            decoration: BoxDecoration(
              color: isWorked ? AppColors.navy : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? AppColors.navy
                    : (isToday ? AppColors.muted : AppColors.border),
                width: isSelected || isToday ? 2 : 1,
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              '${day.day}',
              style: TextStyle(
                fontWeight: isWorked || isToday
                    ? FontWeight.w800
                    : FontWeight.w500,
                color: isWorked ? Colors.white : AppColors.text,
              ),
            ),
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
      appBar: AppBar(title: Text(s.calendarTitle)),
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
                          onPressed: () => _shiftMonth(-1),
                          icon: const Icon(Icons.chevron_left),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                s.monthYear(_month),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                ),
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
                          onPressed: () => _shiftMonth(1),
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
                          cell.day == null
                              ? const SizedBox.shrink()
                              : dayCell(cell.day!),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 16,
                      runSpacing: 6,
                      children: [
                        legend(AppColors.navy, AppColors.navy, s.legendWorked),
                        legend(Colors.white, AppColors.border, s.legendNoPunch),
                        legend(Colors.white, AppColors.muted, s.legendToday),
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
            style: Theme.of(context).textTheme.titleMedium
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
