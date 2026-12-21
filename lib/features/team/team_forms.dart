import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';

import '../../core/formatters.dart';
import '../../core/models.dart';
import '../../data/app_database.dart';
import '../../data/team_store.dart';
import '../../l10n/app_strings.dart';
import '../../state/providers.dart';
import '../common/entry_field.dart';
import '../settings/erase_data.dart';
import 'team_list.dart';
import 'team_state.dart';

const teamColors = [
  Color(0xff225891),
  Color(0xff28766b),
  Color(0xff915525),
  Color(0xff765298),
  Color(0xffa14057),
  Color(0xff426679),
];
Color employeeColor(EmployeeRow p) => teamColors[p.profile['color'] ?? 0];

RoundedRectangleBorder employeeBorder(EmployeeRow p) => RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(20),
  side: BorderSide(color: employeeColor(p), width: 1.5),
);

Future<bool> authenticate(AppStrings s) async {
  try {
    return await LocalAuthentication().authenticate(
      localizedReason: s.tr('Teamdaten öffnen', 'Unlock team data', 'Sblocca dati del team'),
    );
  } catch (_) {
    return false;
  }
}

class ModeSwitch extends ConsumerWidget {
  const ModeSwitch({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);
    final row = ref.watch(businessProvider).valueOrNull;
    final team = row?.enabled ?? false;
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SegmentedButton<bool>(
            key: const Key('mode-switch'),
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: false, label: Text(s.personal)),
              ButtonSegment(value: true, label: Text(s.business)),
            ],
            selected: {team},
            onSelectionChanged: (v) async {
              final store = ref.read(teamStoreProvider);
              final tabs = ref.read(selectedTabProvider.notifier);
              try {
                if (row == null) {
                  await showTeamForm(context, FormKind.business);
                } else {
                  tabs.select(0);
                  await store.configure(decodeFields(row.config), enabled: v.single);
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s.issue(e))));
                }
              }
            },
          ),
          const SizedBox(height: 12),
          Text(s.teamIntro, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    );
  }
}

enum FormKind { business, employee, shift, live }

Future<void> showTeamForm(
  BuildContext context,
  FormKind kind, {

  EmployeeRow? person,
  TeamWork? edit,
  DateTime? day,
  int? selected,
}) => Navigator.push<void>(
  context,
  MaterialPageRoute(builder: (_) => _TeamForm(kind, person, edit, day, selected)),
);

class _TeamForm extends ConsumerStatefulWidget {
  const _TeamForm(this.kind, this.person, this.edit, this.day, this.selected);
  final FormKind kind;

  final EmployeeRow? person;
  final TeamWork? edit;
  final DateTime? day;
  final int? selected;
  @override
  ConsumerState<_TeamForm> createState() => _TeamFormState();
}

class _TeamFormState extends ConsumerState<_TeamForm> {
  final inputs = <String, TextEditingController>{};
  TextEditingController input(String key, [String initial = '']) =>
      inputs.putIfAbsent(key, () => TextEditingController(text: initial));
  String value(String key) => input(key).text.trim();
  int integer(String key) => int.tryParse(value(key)) ?? -1;
  late final Fields config;
  late final AppStrings s;
  late final TeamStore store;
  late AppCurrency currency;
  late RateType type;
  late RoundingMode rounding;
  int interval = 30, color = 0;
  bool locked = false, busy = false, loading = false;
  String? error, category;
  DateTime? since, hire;
  late DateTime start, end;
  final selected = <int>{};
  final rests = <Rest>[];
  List<EmployeeRateRow> history = [];
  bool get business => widget.kind == FormKind.business;
  bool get employee => widget.kind == FormKind.employee;
  bool get live => widget.kind == FormKind.live;
  TeamWork? get edit => widget.edit;
  EmployeeRow? get person => widget.person;

  @override
  void initState() {
    super.initState();
    store = ref.read(teamStoreProvider);
    s = ref.read(stringsProvider);
    config = decodeFields(ref.read(businessProvider).valueOrNull?.config ?? '{}');
    final data = person?.profile ?? config;
    final terms = edit?.terms ?? data;
    currency = AppCurrency.fromCode(terms['currency'] ?? 'EUR');
    type = RateType.values.byName(terms['type'] ?? 'neutral');
    rounding = RoundingMode.values.byName(config['mode'] ?? 'none');
    interval = config['interval'] ?? 30;
    locked = config['locked'] ?? false;
    input('threshold', (config['threshold'] ?? 15).toString());
    input('name', employee ? person?.name ?? '' : config['name'] ?? '');
    input('number', person?.number ?? '');
    input('owner', config['owner'] ?? '');
    input('categories', config['categories'] ?? '');
    input('role', data['role'] ?? '');
    input('note', employee ? data['note'] ?? '' : edit?.row.note ?? '');
    input('minutes', (edit?.row.breakMinutes ?? 0).toString());
    input('overtime', (edit?.row.overtime ?? 0).toString());
    if (business || employee) setRate(terms);
    color =
        data['color'] ??
        (employee
            ? (ref.read(teamProvider).valueOrNull?.people.length ?? 0) % teamColors.length
            : 0);
    hire = DateTime.tryParse(data['hire'] ?? '');
    category = employee ? data['category'] ?? 'regular' : edit?.row.category;
    final day = widget.day ?? DateTime.now();
    start = edit == null
        ? DateTime(day.year, day.month, day.day, 8)
        : DateTime.fromMillisecondsSinceEpoch(edit!.row.start);
    end = edit == null
        ? DateTime(day.year, day.month, day.day, 16)
        : DateTime.fromMillisecondsSinceEpoch(edit!.row.finish!);
    rests.addAll(edit?.rests ?? []);
    if (edit != null) selected.add(edit!.row.employee);
    if (widget.selected != null) selected.add(widget.selected!);
    if (person != null) loadRates();
  }

  void setRate(Fields terms) {
    currency = AppCurrency.fromCode(terms['currency'] ?? 'EUR');
    type = RateType.values.byName(terms['type'] ?? 'neutral');
    input('rate').text = terms['rate'] == null
        ? ''
        : formatNumber(terms['rate'], s.language, decimals: currency.decimals, grouping: false);
  }

  Future<void> loadRates() async {
    loading = true;
    try {
      final rows = await store.rates(person!.id);
      if (!mounted) return;
      setState(() {
        history = rows;
        if (rows.isNotEmpty) setRate(decodeFields(rows.first.terms));
        since = DateUtils.dateOnly(DateTime.now());
        loading = false;
      });
    } catch (e) {
      if (mounted) setState(() => error = s.issue(e));
    }
  }

  @override
  void dispose() {
    for (final c in inputs.values) {
      c.dispose();
    }
    super.dispose();
  }

  Widget field(String key, String label) => EntryField(controller: input(key), label: label);
  Widget options<T>(String label, T current, Map<T, String> values, ValueChanged<T> change) =>
      DropdownButtonFormField<T>(
        initialValue: current,
        isExpanded: true,
        decoration: InputDecoration(labelText: label),
        items: [
          for (final e in values.entries)
            DropdownMenuItem(
              value: e.key,
              child: Text(e.value, overflow: TextOverflow.ellipsis),
            ),
        ],
        onChanged: (v) {
          if (v != null) setState(() => change(v));
        },
      );

  Future<DateTime?> date(DateTime day) => showDatePicker(
    context: context,
    initialDate: day,
    firstDate: DateTime(1900),
    lastDate: DateTime(2200),
  );

  /// Jeder Knopf öffnet genau einen Dialog. Bei einer Datumsänderung
  /// bleibt die Uhrzeit einschließlich der Sekunden eines Live-Starts erhalten.
  Future<void> pickPart(DateTime current, bool calendar, ValueChanged<DateTime> update) async {
    final day = calendar ? await date(current) : current;
    if (day == null || !mounted) return;
    final time = calendar
        ? TimeOfDay.fromDateTime(current)
        : await showTimePicker(context: context, initialTime: TimeOfDay.fromDateTime(current));
    if (time == null || !mounted) return;
    if (DateUtils.isSameDay(day, current) && time == TimeOfDay.fromDateTime(current)) return;
    final result = DateTime(
      day.year,
      day.month,
      day.day,
      time.hour,
      time.minute,
      calendar ? current.second : 0,
      calendar ? current.millisecond : 0,
    );
    // Bei der Umstellung auf Sommerzeit existieren manche Uhrzeiten nicht.
    if (result.hour != time.hour || !DateUtils.isSameDay(day, result)) {
      setState(() => error = s.issue(TeamError.invalid));
      return;
    }
    setState(() {
      error = null;
      update(result);
    });
  }

  Widget moment(String label, DateTime value, ValueChanged<DateTime> update) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      Text(label, style: Theme.of(context).textTheme.titleSmall),
      Wrap(
        spacing: 12,
        runSpacing: 8,
        children: [
          OutlinedButton.icon(
            icon: const Icon(Icons.calendar_month_outlined),
            label: Text(s.formatDate(value)),
            onPressed: () => pickPart(value, true, update),
          ),
          OutlinedButton.icon(
            icon: const Icon(Icons.schedule),
            label: Text(formatTimeHm(value)),
            onPressed: () => pickPart(value, false, update),
          ),
        ],
      ),
    ],
  );

  Future<void> confirmDelete(EmployeeRow employee, TeamWork work) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        scrollable: true,
        title: Text(s.deleteTitle),
        content: Text(
          '${employee.label}\n${s.formatDateTime(work.start)} – ${s.formatDateTime(work.end!)}\n\n${s.tr("Die Schicht wird mit allen Pausen und Änderungen dauerhaft gelöscht.", "This shift, its breaks and its edit history will be permanently deleted.", "Il turno, le pause e la cronologia delle modifiche saranno eliminati definitivamente.")}',
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(s.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(ctx).colorScheme.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(s.delete),
          ),
        ],
      ),
    );
    if (mounted && confirmed == true) await run(() => store.deleteShift(work));
  }

  List<Widget> get profileFields => [
    field(
      'name',
      business ? s.businessName : s.tr('Vor- und Nachname', 'Full name', 'Nome e cognome'),
    ),
    if (business) ...[
      field('owner', s.profileName),
      field(
        'categories',
        s.tr(
          'Eigene Schichtarten (mit Komma trennen)',
          'Custom shifts (comma separated)',
          'Turni personalizzati (separati da virgola)',
        ),
      ),
      options(s.roundingSection, rounding, {
        for (final m in RoundingMode.values) m: s.roundingModeLabel(m),
      }, (v) => rounding = v),
      if (rounding != RoundingMode.none)
        options(s.tr('Intervall', 'Interval', 'Intervallo'), interval, {
          for (final n in [15, 30, 60]) n: s.intervalOption(n),
        }, (v) => interval = v),
      if (rounding == RoundingMode.threshold) field('threshold', s.thresholdTitle),
      SwitchListTile(
        value: locked,
        onChanged: (v) => setState(() => locked = v),
        title: Text(
          s.tr(
            'Gerätesperre für Teamdaten',
            'Require device authentication',
            'Proteggi con blocco dispositivo',
          ),
        ),
      ),
      Text(s.responsibility),
    ] else ...[
      field('number', s.tr('Personalnummer', 'Employee ID', 'Matricola')),
      field('role', s.tr('Rolle', 'Role', 'Ruolo')),
      ListTile(
        title: Text(s.tr('Eintritt', 'Hire date', 'Data di assunzione')),
        trailing: Text(hire == null ? '—' : s.formatDate(hire!)),
        onTap: () async {
          final d = await date(hire ?? DateTime.now());
          if (mounted && d != null) setState(() => hire = d);
        },
      ),
      categories,
      Wrap(
        spacing: 4,
        runSpacing: 8,
        children: [
          for (var i = 0; i < teamColors.length; i++)
            IconButton(
              onPressed: () => setState(() => color = i),
              icon: Icon(
                i == color ? Icons.check_circle : Icons.circle_outlined,
                color: teamColors[i],
              ),
            ),
        ],
      ),
      field('note', s.editorNote),
    ],
    options(s.currencyLabel, currency, {for (final c in AppCurrency.values) c: c.code}, (c) {
      final amount = parseLocalizedDecimal(value('rate'));
      currency = c;
      if (amount != null) {
        input('rate').text = formatNumber(
          amount,
          s.language,
          decimals: c.decimals,
          grouping: false,
        );
      }
    }),
    options(s.rateSection, type, {
      for (final t in RateType.values) t: s.rateTypeLabel(t),
    }, (v) => type = v),
    rateField,
    if (employee) ...[
      ListTile(
        title: Text(s.tr('Lohn gültig ab', 'Rate effective from', 'Tariffa valida dal')),
        trailing: Text(since == null ? '—' : s.formatDate(since!)),
        onTap: () async {
          final d = await date(since ?? DateTime.now());
          if (d != null && mounted) setState(() => since = d);
        },
      ),
      Text(s.historyHelp),
      for (final r in history)
        Text(
          '${r.since == 0 ? '—' : s.formatDate(DateTime.fromMillisecondsSinceEpoch(r.since))} · ${decodeFields(r.terms)['rate'] ?? '—'} ${decodeFields(r.terms)['currency']}',
        ),
      if (person != null) ...[
        OutlinedButton(
          onPressed: busy ? null : () => archive(false),
          child: Text(
            person!.archived
                ? s.tr('Reaktivieren', 'Reactivate', 'Riattiva')
                : s.tr('Archivieren', 'Archive', 'Archivia'),
          ),
        ),
        if (person!.archived)
          TextButton(
            onPressed: busy ? null : () => archive(true),
            child: Text(
              s.tr(
                'Person samt Schichten löschen',
                'Delete employee and shifts',
                'Elimina dipendente e turni',
              ),
            ),
          ),
      ],
    ],
  ];

  Widget get rateField => EntryField(
    controller: input('rate'),
    label: '${s.rateLabel} (${currency.code})',
    rateLanguage: s.language,
    currency: currency,
  );
  Widget get categories => options(s.editorCategory, category ?? '', {
    if (!employee && edit == null) '': s.tr('Je Mitarbeiter', 'Per employee', 'Per dipendente'),
    for (final c in ShiftCategory.values) c.name: s.categoryLabel(c),
    for (final label in (config['categories'] as String? ?? '').split(','))
      if (label.trim().isNotEmpty) ShiftCategory.custom(label).name: label.trim(),
    if (category != null) category!: s.categoryLabel(ShiftCategory.fromStorage(category!)),
  }, (v) => category = v.isEmpty ? null : v);

  Future<void> archive(bool remove) async {
    if (remove &&
        await showEraseConfirmation(
              context,
              s,
              scope:
                  '${person!.label} · ${s.tr('Person samt Schichten löschen', 'Delete employee and shifts', 'Elimina dipendente e turni')}',
            ) !=
            true) {
      return;
    }
    if (!mounted) return;
    await run(() => store.archive(person!.id, !person!.archived, remove: remove));
  }

  /// Pausenzeiten lassen sich einzeln bearbeiten. Erst beim Speichern
  /// sortieren, damit die Eingabefelder während der Korrektur stehen bleiben.
  void addBreak() {
    final a = rests.isEmpty ? start.millisecondsSinceEpoch : rests.last.end!;
    setState(() => rests.add((start: a, end: a + const Duration(minutes: 30).inMilliseconds)));
  }

  Widget breakEditor(int index) {
    final rest = rests[index];
    return Column(
      spacing: 12,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                '${s.pause} ${index + 1}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
            IconButton(
              tooltip: s.delete,
              icon: const Icon(Icons.clear),
              onPressed: () => setState(() => rests.removeAt(index)),
            ),
          ],
        ),
        moment(s.editorStart, DateTime.fromMillisecondsSinceEpoch(rest.start), (v) {
          rests[index] = (start: v.millisecondsSinceEpoch, end: rest.end);
        }),
        moment(s.editorEnd, DateTime.fromMillisecondsSinceEpoch(rest.end!), (v) {
          rests[index] = (start: rest.start, end: v.millisecondsSinceEpoch);
        }),
      ],
    );
  }

  List<Widget> shiftFields(TeamData data) {
    final people = data.people.where(
      (p) => edit == null ? !p.archived : p.id == edit!.row.employee,
    );
    final currencies = {
      for (final p in people)
        if (selected.contains(p.id))
          edit?.currency.code ?? data.currencyAt(p.id, start) ?? config['currency'] ?? 'EUR',
    };
    if (currencies.length == 1) currency = AppCurrency.fromCode(currencies.single);
    return [
      Text(s.staff, style: Theme.of(context).textTheme.titleMedium),
      Wrap(
        spacing: 10,
        runSpacing: 8,
        children: [
          for (final p in people)
            FilterChip(
              side: employeeBorder(p).side,
              label: Text(p.label),
              selected: selected.contains(p.id),
              onSelected: edit != null
                  ? null
                  : (v) => setState(() {
                      v ? selected.add(p.id) : selected.remove(p.id);
                      input('rate').clear();
                    }),
            ),
        ],
      ),
      categories,
      if (!live) ...[
        moment(s.editorStart, start, (d) {
          // Bei neuen Tagesschichten folgt das Enddatum dem Starttag.
          // Eine bereits gewählte Enduhrzeit bleibt dabei unverändert.
          if (edit == null && DateUtils.isSameDay(start, end) && !DateUtils.isSameDay(d, start)) {
            end = DateTime(d.year, d.month, d.day, end.hour, end.minute);
          }
          start = d;
        }),
        moment(s.editorEnd, end, (d) => end = d),
        if (rests.isEmpty)
          EntryField(
            controller: input('minutes'),
            label: '${s.pause} (min)',
            onChanged: (_) => setState(() {}),
          ),
        for (var i = 0; i < rests.length; i++) breakEditor(i),
        if (rests.isNotEmpty || integer('minutes') == 0 || value('minutes').isEmpty)
          OutlinedButton.icon(
            onPressed: addBreak,
            icon: const Icon(Icons.more_time),
            label: Text(s.pause),
          ),
        field('overtime', '${s.overtimeLabel} (min)'),
        if (edit != null) Text('${s.rateLabel} · ${edit!.rate ?? '—'} ${currency.code}'),
        if (currencies.length <= 1) ...[
          Text(
            s.tr(
              'Leer lassen für den bisherigen Satz. Eine Eingabe gilt für die gesamte Auswahl.',
              'Leave empty to retain rates. An override applies to everyone selected.',
              'Lascia vuoto per mantenere le tariffe. Il valore vale per tutti i selezionati.',
            ),
          ),
          rateField,
        ],
      ],
      field('note', s.editorNote),
    ];
  }

  Future<void> run(Future<void> Function() task) async {
    if (busy) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await task();
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        setState(() {
          busy = false;
          error = s.issue(e);
        });
      }
    }
  }

  Future<void> save() => run(() async {
    final amount = parseLocalizedDecimal(value('rate'));
    if (value('rate').isNotEmpty && (amount == null || !amount.isFinite || amount < 0)) {
      throw TeamError.invalid;
    }
    final pay = {'currency': currency.code, 'type': type.name, 'rate': amount};
    if (business) {
      if (value('name').isEmpty ||
          rounding == RoundingMode.threshold &&
              (integer('threshold') < 1 || integer('threshold') > interval)) {
        throw TeamError.invalid;
      }
      if (locked && !await authenticate(s)) throw TeamError.lock;
      if (!mounted) return;
      ref.read(selectedTabProvider.notifier).select(0);
      await store.configure({
        ...config,
        ...pay,
        'name': value('name'),
        'owner': value('owner'),
        'categories': value('categories'),
        'locked': locked,
        'mode': rounding.name,
        'interval': interval,
        'threshold': rounding == RoundingMode.threshold ? integer('threshold') : 15,
      });
    } else if (employee) {
      await store.employee(
        value('name'),
        value('number'),
        {
          ...pay,
          'hire': hire?.toIso8601String(),
          'role': value('role'),
          'note': value('note'),
          'color': color,
          'category': category,
        },
        pay,
        since ?? DateTime.fromMillisecondsSinceEpoch(0),
        id: person?.id,
      );
    } else {
      await store.record(
        selected,
        live ? DateTime.now() : start,
        end: live ? null : end,
        minutes: value('minutes').isEmpty ? 0 : integer('minutes'),
        overtime: value('overtime').isEmpty ? 0 : integer('overtime'),
        rests: [...rests]..sort((a, b) => a.start.compareTo(b.start)),
        rate: amount,
        rateCurrency: currency,
        category: category,
        note: value('note'),
        startOffset: start.millisecondsSinceEpoch == edit?.row.start ? edit?.row.startOffset : null,
        endOffset: end.millisecondsSinceEpoch == edit?.row.finish ? edit?.row.endOffset : null,
        edit: edit,
      );
    }
  });

  @override
  Widget build(BuildContext context) {
    final data = employee || business ? null : ref.watch(teamProvider).valueOrNull;
    final title = business
        ? s.businessName
        : employee
        ? person?.label ?? s.addStaff
        : live
        ? s.punchStart
        : edit == null
        ? s.addWork
        : s.editorEditTitle;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: loading || !business && !employee && data == null
            ? Center(child: Text(error ?? '…'))
            : TeamList(
                spacing: 20,
                children: [
                  if (business || employee) ...profileFields else ...shiftFields(data!),
                  if (error != null)
                    Text(error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                  if (edit != null && data!.byId.containsKey(edit!.row.employee))
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Theme.of(context).colorScheme.error,
                      ),
                      icon: const Icon(Icons.delete_outline),
                      label: Text(s.tr('Schicht löschen', 'Delete shift', 'Elimina turno')),
                      onPressed: busy
                          ? null
                          : () => confirmDelete(data.byId[edit!.row.employee]!, edit!),
                    ),
                  FilledButton(
                    onPressed: busy ? null : save,
                    child: Text(live ? s.punchStart : s.save),
                  ),
                ],
              ),
      ),
    );
  }
}
