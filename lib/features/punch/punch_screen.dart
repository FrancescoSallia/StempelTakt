import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../../core/formatters.dart';
import '../../core/models.dart';
import '../../core/time_calculator.dart';
import '../../state/providers.dart';
import '../common/widgets.dart';
import '../shifts/shift_editor_sheet.dart';
import '../voice/voice_sheet.dart';
import 'punch_button.dart';

/// Startseite: Stempeln, Schichtart wählen, Tages-/Monatsübersicht, letzte Schichten.
class PunchScreen extends ConsumerStatefulWidget {
  const PunchScreen({super.key});

  @override
  ConsumerState<PunchScreen> createState() => _PunchScreenState();
}

class _PunchScreenState extends ConsumerState<PunchScreen> {
  String _company = '';
  String _selectedCompany(WorkProfile profile) =>
      profile.companies.contains(_company) ? _company : '';
  ShiftCategory _category = ShiftCategory.regular;

  /// Startet eine Sitzung mit der ausgewählten Kategorie oder beendet die
  /// laufende Sitzung. Für die Rückmeldung zählen die gespeicherten Zeiten
  /// einschließlich der Mindestdauer.
  Future<void> _togglePunch(ActivePunch? active, {bool changeBreak = false}) async {
    if (_saving || !ref.read(activePunchProvider).hasValue) return;
    _saving = true;
    try {
      if (changeBreak && active != null) {
        await ref.read(shiftActionsProvider).toggleBreak(active);
      } else {
        await _savePunch(active);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(ref.read(stringsProvider).errorGeneric)));
      }
    } finally {
      _saving = false;
    }
  }

  bool _saving = false;

  Future<void> _savePunch(ActivePunch? active) async {
    final s = ref.read(stringsProvider);
    final settings = ref.read(currentSettingsProvider);
    final actions = ref.read(shiftActionsProvider);
    final messenger = ScaffoldMessenger.of(context);

    if (active == null) {
      await actions.startPunch(
        settings.profile.available(_category),
        company: _selectedCompany(settings.profile),
      );
      messenger.showSnackBar(SnackBar(content: Text(s.punchStartedMessage)));
      return;
    }
    final saved = await actions.stopPunch(active);
    if (!mounted) return;
    final calc = calculateEntry(saved, settings.rounding);
    messenger.showSnackBar(
      SnackBar(
        action: SnackBarAction(
          label: s.edit,
          onPressed: () {
            if (mounted) showShiftEditor(context, shift: saved);
          },
        ),
        content: Text(
          s.punchSavedMessage(
            '${formatHoursDecimal(calc.roundedHours, settings.language)} · ${formatCurrency(calc.earnings, settings.language, saved.pay.currency)}',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final settings = ref.watch(currentSettingsProvider);
    final shifts = ref.watch(shiftsProvider).valueOrNull ?? const <ShiftEntry>[];
    final active = ref.watch(activePunchProvider).valueOrNull;
    final keys = ref.watch(tourKeysProvider);
    final lang = settings.language;

    final now = DateTime.now();
    // Die laufende Sitzung wird separat angezeigt. Erst nach dem Ausstempeln
    // gehört sie zu den abgeschlossenen Schichten in beiden Summen.
    final todaySummary = summarizeShifts(
      filterShiftsByPeriod(shifts, kind: PeriodKind.day, anchor: now),
      settings.rounding,
    );
    final monthSummary = summarizeShifts(
      filterShiftsByPeriod(shifts, kind: PeriodKind.month, anchor: now),
      settings.rounding,
    );
    final recent = shifts.take(6).toList(); // shiftsProvider ist bereits absteigend sortiert

    return Scaffold(
      appBar: AppBar(title: const BrandLogo(height: 32)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          Center(
            child: Container(
              key: keys.punchButton,
              child: PunchButton(
                active: active != null,
                paused: active?.pausedAt != null,
                label: active != null ? s.punchStop : s.punchStart,
                onPressed: () => _togglePunch(active),
              ),
            ),
          ),
          const SizedBox(height: 4),
          if (active != null) ...[
            Center(
              child: _ElapsedText(active: active, pauseLabel: s.pause),
            ),
            const SizedBox(height: 8),
            Center(
              child: OutlinedButton.icon(
                key: const Key('private-pause'),
                icon: Icon(active.pausedAt == null ? Icons.pause : Icons.play_arrow),
                label: Text(active.pausedAt == null ? s.pause : s.resume),
                onPressed: () => _togglePunch(active, changeBreak: true),
              ),
            ),
            const SizedBox(height: 4),
            Center(
              child: Text(
                '${s.punchRunningSince(formatTimeHm(active.startedAt))} · ${s.categoryLabel(active.category)} · ${s.payLabel(active.pay)}',
                style: const TextStyle(color: AppColors.muted),
              ),
            ),
          ],
          const SizedBox(height: 4),
          Center(
            child: Text(
              active != null ? s.punchRunningHint : s.punchIdleHint,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.muted, fontSize: 13),
            ),
          ),
          const SizedBox(height: 20),
          if (active == null)
            CompanyPicker(
              companies: settings.profile.companies,
              value: _selectedCompany(settings.profile),
              onChanged: (v) => setState(() => _company = v ?? ''),
            )
          else if (active.company.isNotEmpty)
            Center(
              child: Text(active.company, style: const TextStyle(fontWeight: FontWeight.w600)),
            ),
          Container(
            key: keys.shifts,
            child: SectionCard(
              title: s.punchCategoryTitle,
              child: Opacity(
                // Während eine Schicht läuft, ist die Art festgelegt.
                opacity: active != null ? 0.5 : 1,
                child: IgnorePointer(
                  ignoring: active != null,
                  child: CategoryChips(
                    selected: active?.category ?? settings.profile.available(_category),
                    onSelected: (c) => setState(() => _category = c),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  key: const Key('add-manual'),
                  onPressed: () => showShiftEditor(context),
                  icon: const Icon(Icons.edit_calendar_outlined),
                  label: Text(s.addManually),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  key: keys.voice,
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      key: const Key('add-voice'),
                      onPressed: () => showVoiceSheet(context),
                      icon: const Icon(Icons.mic),
                      label: Text(s.voiceEntry),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _SummaryCard(
                  title: s.punchTodayTitle,
                  hours: formatHoursDecimal(todaySummary.totalRoundedHours, lang),
                  money: s.earningsLines(todaySummary, settings.profile.currency).join('\n'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _SummaryCard(
                  title: s.punchMonthTitle,
                  hours: formatHoursDecimal(monthSummary.totalRoundedHours, lang),
                  money: s.earningsLines(monthSummary, settings.profile.currency).join('\n'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Text(
            s.punchRecentTitle,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(fontWeight: FontWeight.w700, color: AppColors.navy),
          ),
          const SizedBox(height: 8),
          if (recent.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(s.punchNoShifts, style: const TextStyle(color: AppColors.muted)),
            ),
          for (final shift in recent)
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

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.title, required this.hours, required this.money});
  final String title;
  final String hours;
  final String money;

  @override
  Widget build(BuildContext context) =>
      StatTile(label: '$title · $hours', value: money, emphasized: false);
}

/// Laufende Zeit als HH:MM:SS (aktualisiert sich jede Sekunde).
class _ElapsedText extends StatefulWidget {
  const _ElapsedText({required this.active, required this.pauseLabel});
  final ActivePunch active;
  final String pauseLabel;

  @override
  State<_ElapsedText> createState() => _ElapsedTextState();
}

class _ElapsedTextState extends State<_ElapsedText> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Der Timer löst nur die Anzeige aus. Die Differenz zur Startzeit bleibt
    // auch nach einer Pause im Hintergrund aussagekräftig.
    final now = DateTime.now();
    final active = widget.active;
    final seconds = active.breaksAt(now);
    return Column(
      children: [
        Text(
          formatElapsed(active.workedAt(now)),
          style: const TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.w800,
            color: AppColors.navy,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        if (seconds > 0 || active.pausedAt != null)
          Text(
            '${widget.pauseLabel} · ${formatElapsed(Duration(seconds: seconds))}',
            style: TextStyle(
              fontWeight: active.pausedAt == null ? FontWeight.normal : FontWeight.bold,
            ),
          ),
      ],
    );
  }
}
