import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../common/entry_field.dart';
import '../../core/formatters.dart';
import '../../core/models.dart';
import '../../core/time_calculator.dart';
import '../../state/providers.dart';
import '../common/widgets.dart';

/// Öffnet den Editor zum Anlegen (`shift == null`) oder Bearbeiten einer Schicht.
Future<void> showShiftEditor(BuildContext context, {ShiftEntry? shift, DateTime? initialDate}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    builder: (_) => ShiftEditorSheet(shift: shift, initialDate: initialDate),
  );
}

class ShiftEditorSheet extends ConsumerStatefulWidget {
  const ShiftEditorSheet({super.key, this.shift, this.initialDate});

  final ShiftEntry? shift;
  final DateTime? initialDate;

  @override
  ConsumerState<ShiftEditorSheet> createState() => _ShiftEditorSheetState();
}

class _ShiftEditorSheetState extends ConsumerState<ShiftEditorSheet> {
  late DateTime _date;
  late TimeOfDay _start;
  late TimeOfDay _end;
  String _company = '';
  late ShiftCategory _category;
  late final TextEditingController _note;
  final _overtime = TextEditingController();

  final _pause = TextEditingController();

  /// Ganze Minuten genügen für Nachträge. Bei gestempelten Pausen erhält
  /// das optionale Sekundenfeld die Genauigkeit auch nach einer Korrektur.
  int? get _breakSeconds {
    final text = _pause.text.trim();
    if (text.isEmpty) return 0;
    if (!RegExp(r'^\d{1,7}(:[0-5]\d)?$').hasMatch(text)) return null;
    final parts = text.split(':');
    final seconds = int.parse(parts.first) * 60 + (parts.length == 2 ? int.parse(parts.last) : 0);
    return seconds <= _endDt.difference(_startDt).inSeconds ? seconds : null;
  }

  int? get _minutes {
    final pause = _breakSeconds;
    if (pause == null) return null;
    final duration = ((_endDt.difference(_startDt).inSeconds - pause) / 60).round();
    if (_category == ShiftCategory.overtime) return duration;
    return parseOvertime(_overtime.text, duration);
  }

  @override
  void initState() {
    super.initState();
    // Beim Bearbeiten stammen alle Felder aus der Schicht. Bei einem neuen
    // Eintrag bestimmt der aufrufende Kalender nur den Tag.
    final shift = widget.shift;
    if (shift != null) {
      _date = DateTime(shift.start.year, shift.start.month, shift.start.day);
      _start = TimeOfDay.fromDateTime(shift.start);
      _end = TimeOfDay.fromDateTime(shift.end);
      _company = shift.company;
      if (shift.breakSeconds > 0) {
        final seconds = shift.breakSeconds;
        _pause.text = seconds % 60 == 0
            ? '${seconds ~/ 60}'
            : '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, "0")}';
      }
      _category = shift.category;
      if (shift.category != ShiftCategory.overtime && shift.overtimeMinutes > 0) {
        final m = shift.overtimeMinutes;
        _overtime.text = '${m ~/ 60}:${(m % 60).toString().padLeft(2, "0")}';
      }
      _note = TextEditingController(text: shift.note);
    } else {
      final d = widget.initialDate ?? DateTime.now();
      _date = DateTime(d.year, d.month, d.day);
      _start = const TimeOfDay(hour: 9, minute: 0);
      _end = const TimeOfDay(hour: 17, minute: 0);
      _category = ref.read(currentSettingsProvider).profile.categories.first;
      _note = TextEditingController();
    }
  }

  @override
  void dispose() {
    _pause.dispose();
    _overtime.dispose();
    _note.dispose();
    super.dispose();
  }

  /// Beim Nachtragen von Überstunden und Notizen bleiben sekundengenaue
  /// Stempelzeiten erhalten. Erst eine Änderung der Uhrzeit setzt Sekunden
  /// zurück, damit allein das Öffnen des Editors den Verdienst nicht verändert.
  bool get _sameStart =>
      widget.shift != null &&
      DateUtils.isSameDay(_date, widget.shift!.start) &&
      _start == TimeOfDay.fromDateTime(widget.shift!.start);
  bool get _sameTimes => _sameStart && _end == TimeOfDay.fromDateTime(widget.shift!.end);
  DateTime get _startDt =>
      _sameStart ? widget.shift!.start : combineDateAndTime(_date, _start.hour, _start.minute);
  DateTime get _endDt =>
      _sameTimes ? widget.shift!.end : resolveShiftEnd(_startDt, _end.hour, _end.minute);
  bool get _identical => !_sameTimes && _start == _end;
  bool get _endsNextDay => _endDt.day != _startDt.day;

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1),
      lastDate: DateTime(9999, 12, 31),
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<TimeOfDay?> _pickTime(TimeOfDay initial) => showTimePicker(
    context: context,
    initialTime: initial,
    builder: (ctx, child) =>
        MediaQuery(data: MediaQuery.of(ctx).copyWith(alwaysUse24HourFormat: true), child: child!),
  );

  /// Legt eine manuelle Schicht an oder aktualisiert die vorhandene. Beim
  /// Bearbeiten bleiben ID, ursprüngliche Erfassungsart und Erstellungszeit
  /// erhalten.
  Future<void> _save() async {
    final minutes = _minutes;
    if (_identical || minutes == null) return;
    final s = ref.read(stringsProvider);
    final actions = ref.read(shiftActionsProvider);
    final existing = widget.shift;

    if (existing == null) {
      await actions.addShift(
        start: _startDt,
        end: _endDt,
        company: _company,
        category: _category,
        breakSeconds: _breakSeconds!,
        overtimeMinutes: minutes,
        source: ShiftSource.manual,
        note: _note.text.trim(),
      );
    } else {
      await actions.updateShift(
        existing.copyWith(
          start: _startDt,
          end: _endDt,
          company: _company,
          category: _category,
          breakSeconds: _breakSeconds!,
          overtimeMinutes: minutes,
          note: _note.text.trim(),
        ),
      );
    }
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger.showSnackBar(SnackBar(content: Text(s.shiftSavedMessage)));
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final settings = ref.watch(currentSettingsProvider);
    final lang = settings.language;
    final pay = widget.shift?.pay ?? settings.pay;
    // Die Vorschau verwendet bereits das Ende am Folgetag, falls die Schicht
    // über Mitternacht läuft.
    final calc = calculateShift(
      _startDt,
      _endDt.subtract(Duration(seconds: _breakSeconds ?? 0)),
      pay.rate,
      settings.rounding,
      currency: pay.currency,
    );

    Widget pickerButton(String label, String value, VoidCallback onTap, {Key? key}) => Expanded(
      child: OutlinedButton(
        key: key,
        onPressed: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: const TextStyle(fontSize: 11, color: AppColors.muted)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, MediaQuery.of(context).viewInsets.bottom + 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.shift == null ? s.editorAddTitle : s.editorEditTitle,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800, color: AppColors.navy),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                pickerButton(
                  s.editorDate,
                  s.formatDate(_date),
                  _pickDate,
                  key: const Key('editor-date'),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                pickerButton(s.editorStart, formatTimeHm(_startDt), () async {
                  final t = await _pickTime(_start);
                  if (t != null) setState(() => _start = t);
                }),
                const SizedBox(width: 10),
                pickerButton(s.editorEnd, formatTimeHm(_endDt), () async {
                  final t = await _pickTime(_end);
                  if (t != null) setState(() => _end = t);
                }),
              ],
            ),
            if (_identical)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  s.editorIdenticalTimes,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              )
            else if (_endsNextDay)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  s.editorNextDayHint,
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ),
            const SizedBox(height: 16),
            CompanyPicker(
              companies: settings.profile.companies,
              value: _company,
              onChanged: (v) => setState(() => _company = v ?? ''),
            ),
            Text(s.editorCategory, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            CategoryChips(selected: _category, onSelected: (c) => setState(() => _category = c)),
            const SizedBox(height: 16),
            EntryField(
              key: const Key('private-break-input'),
              controller: _pause,
              label: '${s.pause} (min / min:ss)',
              error: _breakSeconds == null ? s.invalidBreak : null,
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),
            if (_category == ShiftCategory.overtime)
              Text('${s.overtimeLabel}: ${formatMinutesAsClock(calc.rawMinutes)}')
            else
              EntryField(
                key: const Key('overtime-input'),
                controller: _overtime,
                label: s.overtimeInput,
                error: _breakSeconds != null && _minutes == null ? s.invalidOvertime : null,
                onChanged: (_) => setState(() {}),
              ),
            const SizedBox(height: 12),
            EntryField(controller: _note, maxLines: 2, label: s.editorNote),
            const SizedBox(height: 16),
            if (!_identical)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.editorPreview,
                      style: const TextStyle(fontSize: 12, color: AppColors.muted),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${formatCurrency(calc.hourlyRate, lang, pay.currency)} × ${formatHoursDecimal(calc.roundedHours, lang)} = ${formatCurrency(calc.earnings, lang, pay.currency)}',
                      style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.navy),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${s.rawTime}: ${formatMinutesAsClock(calc.rawMinutes)} · ${s.roundingOutcomeText(calc)}',
                      style: const TextStyle(fontSize: 12, color: AppColors.muted),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(s.cancel),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    key: const Key('editor-save'),
                    onPressed: _identical || _minutes == null ? null : _save,
                    child: Text(s.save),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
