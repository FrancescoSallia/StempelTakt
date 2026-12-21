import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/app_database.dart';
import '../../core/models.dart';
import '../../data/team_store.dart';
import '../../state/providers.dart';
import '../legal/legal_sheet.dart';
import '../settings/erase_data.dart';
import '../settings/language_selector.dart';
import 'team_backup.dart';
import 'team_calendar.dart';
import 'team_forms.dart';
import 'team_report.dart';
import 'team_list.dart';
import 'team_state.dart';

/// Über dem Navigator schützen wir auch geöffnete Formulare, wenn die
/// App während der Bearbeitung in den Hintergrund wechselt.
class TeamGuard extends ConsumerStatefulWidget {
  const TeamGuard(this.child, {super.key});
  final Widget child;
  @override
  ConsumerState<TeamGuard> createState() => _TeamGuardState();
}

class _TeamGuardState extends ConsumerState<TeamGuard> {
  bool unlocked = false, checking = false;
  late final AppLifecycleListener listener;
  @override
  void initState() {
    super.initState();
    listener = AppLifecycleListener(
      onPause: () {
        if (!checking && mounted) setState(() => unlocked = false);
      },
    );
  }

  @override
  void dispose() {
    listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final row = ref.watch(businessProvider).valueOrNull;
    final required = row?.enabled == true && decodeFields(row!.config)['locked'] == true;
    if (!required) unlocked = false;
    final hide = required && !unlocked;
    return Stack(
      children: [
        Offstage(offstage: hide, child: widget.child),
        if (hide)
          Material(
            child: Center(
              child: FilledButton.icon(
                icon: const Icon(Icons.lock_outline),
                label: Text(s.tr('Team entsperren', 'Unlock team', 'Sblocca team')),
                onPressed: checking
                    ? null
                    : () async {
                        setState(() => checking = true);
                        final ok = await authenticate(s);
                        if (mounted) {
                          setState(() {
                            unlocked = ok;
                            checking = false;
                          });
                        }
                      },
              ),
            ),
          ),
      ],
    );
  }
}

class TeamShell extends ConsumerStatefulWidget {
  const TeamShell(this.config, {super.key});
  final Fields config;
  @override
  ConsumerState<TeamShell> createState() => _TeamShellState();
}

class _TeamShellState extends ConsumerState<TeamShell> {
  bool archive = false;
  final selected = <int>{};
  Future<void> run(Future<void> Function() task) async {
    try {
      await task();
      if (mounted) setState(selected.clear);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(ref.read(stringsProvider).issue(e))));
      }
    }
  }

  Future<void> guide() async {
    final s = ref.read(stringsProvider);
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        scrollable: true,
        title: Text(s.business),
        content: Text(
          [
            s.teamIntro,
            s.tr(
              '1. Lege Personen und Löhne an. Tippe auf einen Namen für Profil und Berichte.',
              '1. Add people and rates. Tap a name for their profile and reports.',
              '1. Aggiungi persone e tariffe. Tocca un nome per profilo e rapporti.',
            ),
            s.tr(
              '2. Starte, pausiere und stoppe einzeln oder per Mehrfachauswahl. Nutze das Plus für Nachträge.',
              '2. Start, pause and stop individually or as a group. Use + for past shifts.',
              '2. Avvia, sospendi e termina singolarmente o in gruppo. Usa + per turni passati.',
            ),
            s.tr(
              '3. Tippe im Kalender auf eine beendete Schicht. Ändere Datum und Uhrzeit getrennt oder lösche die Schicht nach Bestätigung. Filtere vor dem PDF-Export nach Person und Zeitraum.',
              '3. Tap a completed shift in the calendar. Edit dates and times separately or confirm deletion. Filter by employee and period before exporting.',
              '3. Tocca un turno concluso nel calendario. Modifica data e ora separatamente o conferma la cancellazione. Filtra per persona e periodo prima di esportare.',
            ),
            s.tr(
              '4. Unter Einstellungen kannst du dein Team lokal sichern. Gib das Passwort zweimal ein. Mit dem Augensymbol prüfst du deine Eingabe.',
              '4. Back up your team locally in Settings. Enter the password twice. Tap the eye to check what you typed.',
              '4. Salva il backup locale del team nelle impostazioni. Inserisci due volte la password. Tocca l’occhio per verificarla.',
            ),
            s.tr(
              'Die Rechtstexte findest du jederzeit in den Einstellungen.',
              'You can read the legal notices in Settings at any time.',
              'Puoi consultare le note legali in qualsiasi momento nelle impostazioni.',
            ),
            s.responsibility,
          ].join('\n\n'),
        ),
        actions: [FilledButton(onPressed: () => Navigator.pop(ctx), child: Text(s.tourFinish))],
      ),
    );
    if (mounted) await ref.read(teamStoreProvider).configure({...widget.config, 'guided': true});
  }

  @override
  void initState() {
    super.initState();
    if (widget.config['guided'] != true) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) guide();
      });
    }
  }

  Future<void> profile(EmployeeRow p) async {
    final s = ref.read(stringsProvider);
    final action = await showModalBottomSheet<int>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: Text(p.label), subtitle: Text(p.profile['role'] ?? '')),
            ListTile(
              leading: const Icon(Icons.edit_outlined),
              title: Text(s.tr('Profil bearbeiten', 'Edit profile', 'Modifica profilo')),
              onTap: () => Navigator.pop(ctx, 0),
            ),
            ListTile(
              leading: const Icon(Icons.bar_chart),
              title: Text(s.navAnalytics),
              onTap: () => Navigator.pop(ctx, 1),
            ),
          ],
        ),
      ),
    );
    if (!mounted || action == null) return;
    if (action == 0) {
      setState(selected.clear);
      await showTeamForm(context, FormKind.employee, person: p);
      return;
    }
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(p.label)),
          body: Consumer(
            builder: (_, ref, __) {
              final data = ref.watch(teamProvider).valueOrNull;
              return data == null
                  ? const SizedBox()
                  : TeamCalendar(data, analytics: true, employee: p.id);
            },
          ),
        ),
      ),
    );
  }

  Widget dashboard(TeamData data) {
    final s = ref.watch(stringsProvider);
    final store = ref.read(teamStoreProvider);
    final now = ref.watch(teamClockProvider).valueOrNull ?? DateTime.now();
    final paused = data.active.values.where((w) => w.paused).length;
    final people = data.people.where((p) => p.archived == archive).toList();
    final today = data.work.where((w) => DateUtils.isSameDay(now, w.start));
    final group = data.active.values.where((w) => selected.contains(w.row.employee)).toList();
    final idle = selected
        .where((id) => data.byId[id]?.archived == false && !data.active.containsKey(id))
        .toSet();

    Widget action(PunchAction action, Iterable<TeamWork> list) {
      final (icon, label) = switch (action) {
        PunchAction.pause => (Icons.pause, s.pause),
        PunchAction.resume => (Icons.play_arrow, s.resume),
        PunchAction.stop => (Icons.stop, s.punchStop),
      };
      return IconButton(
        tooltip: label,
        icon: Icon(icon),
        onPressed: () => run(() => store.punch(list, action, DateTime.now())),
      );
    }

    return TeamList(
      children: [
        Card(
          color: const Color(0xff0a1d37),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: DefaultTextStyle(
              style: const TextStyle(color: Colors.white, height: 1.55),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${s.active} ${data.active.length - paused}   ·   ${s.pause} $paused   ·   ${s.inactive} ${data.people.where((p) => !p.archived).length - data.active.length}',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),
                  const Divider(height: 28, color: Colors.white30),
                  Text('${s.today} · ${s.formatDate(now)}'),
                  const SizedBox(height: 8),
                  Text(teamTotals(s, today, now.millisecondsSinceEpoch)),
                ],
              ),
            ),
          ),
        ),
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            FilledButton.icon(
              icon: const Icon(Icons.person_add_alt),
              onPressed: () => showTeamForm(context, FormKind.employee),
              label: Text(s.addStaff),
            ),
            if (data.people.any((p) => !p.archived))
              OutlinedButton.icon(
                icon: const Icon(Icons.add),
                onPressed: () => showTeamForm(context, FormKind.shift),
                label: Text(s.addWork),
              ),
            if (data.people.any((p) => p.archived))
              FilterChip(
                label: Text(s.archived),
                selected: archive,
                onSelected: (v) => setState(() {
                  archive = v;
                  selected.clear();
                }),
              ),
          ],
        ),
        if (selected.isNotEmpty)
          Wrap(
            spacing: 8,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              IconButton(icon: const Icon(Icons.clear), onPressed: () => setState(selected.clear)),
              Text('${selected.length}'),
              if (idle.isNotEmpty)
                TextButton(
                  onPressed: () => run(() => store.record(idle, DateTime.now())),
                  child: Text('${s.punchStart} (${idle.length})'),
                ),
              if (group.any((w) => !w.paused))
                action(PunchAction.pause, group.where((w) => !w.paused)),
              if (group.any((w) => w.paused))
                action(PunchAction.resume, group.where((w) => w.paused)),
              if (group.isNotEmpty) action(PunchAction.stop, group),
            ],
          ),
        for (final p in people)
          Builder(
            builder: (_) {
              final work = data.active[p.id];
              final elapsed = (work?.elapsed(now.millisecondsSinceEpoch) ?? 0) ~/ 1000;
              String two(int n) => n.toString().padLeft(2, '0');
              return Card(
                shape: employeeBorder(p),
                child: Column(
                  children: [
                    ListTile(
                      minVerticalPadding: 14,
                      onTap: () => profile(p),
                      leading: CircleAvatar(
                        backgroundColor: employeeColor(p),
                        foregroundColor: Colors.white,
                        child: Text(p.name.characters.first.toUpperCase()),
                      ),
                      title: Text(p.label),
                      subtitle: Text(
                        work == null
                            ? archive
                                  ? s.archived
                                  : s.inactive
                            : '${work.paused ? s.pause : s.active} · ${s.formatDateTime(work.start)}\n${s.categoryLabel(ShiftCategory.fromStorage(work.row.category))}',
                      ),
                      trailing: archive
                          ? null
                          : Checkbox(
                              value: selected.contains(p.id),
                              onChanged: (v) => setState(() {
                                v == true ? selected.add(p.id) : selected.remove(p.id);
                              }),
                            ),
                    ),
                    if (!archive)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                        child: Row(
                          children: [
                            if (work == null)
                              TextButton.icon(
                                onPressed: () => run(() => store.record({p.id}, DateTime.now())),
                                label: Text(s.punchStart),
                                icon: const Icon(Icons.play_arrow),
                              )
                            else ...[
                              Expanded(
                                child: Text(
                                  '${two(elapsed ~/ 3600)}:${two(elapsed ~/ 60 % 60)}:${two(elapsed % 60)}',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                              ),
                              action(work.paused ? PunchAction.resume : PunchAction.pause, [work]),
                              const SizedBox(width: 8),
                              action(PunchAction.stop, [work]),
                            ],
                          ],
                        ),
                      ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }

  Widget settings(TeamData data) {
    final s = ref.watch(stringsProvider);
    final db = ref.read(databaseProvider);
    final erase = s.tr('Teamdaten löschen', 'Erase team data', 'Elimina dati del team');
    return TeamList(
      spacing: 12,
      children: [
        const ModeSwitch(),
        const LanguageSelector(),
        ListTile(
          leading: const Icon(Icons.business),
          title: Text(widget.config['name']),
          subtitle: Text(s.businessName),
          onTap: () => showTeamForm(context, FormKind.business),
        ),
        ListTile(leading: const Icon(Icons.help_outline), title: Text(s.replayTour), onTap: guide),
        ListTile(
          key: const Key('team-legal'),
          leading: const Icon(Icons.policy_outlined),
          title: Text(s.viewLegal),
          onTap: () => showLegalSheet(context),
        ),
        ListTile(
          leading: const Icon(Icons.lock_outline),
          title: Text(
            s.tr(
              'Verschlüsselte Teamsicherung',
              'Encrypted team backup',
              'Backup cifrato del team',
            ),
          ),
          onTap: () => backupDialog(context, db, s, true),
        ),
        if (data.people.isEmpty)
          ListTile(
            leading: const Icon(Icons.restore),
            title: Text(s.tr('Teamsicherung laden', 'Restore team', 'Ripristina team')),
            onTap: () => backupDialog(context, db, s, false),
          ),
        Text(
          s.responsibility,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5),
        ),
        ListTile(
          leading: const Icon(Icons.delete_outline),
          title: Text(erase),
          onTap: () async {
            if (await showEraseConfirmation(context, s, scope: erase) == true && mounted) {
              await run(db.eraseTeam);
            }
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final tab = ref.watch(teamTabProvider);
    final labels = ['Team', s.navCalendar, s.navAnalytics, s.navSettings];
    const icons = [
      Icons.groups_outlined,
      Icons.calendar_month_outlined,
      Icons.bar_chart_outlined,
      Icons.settings_outlined,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(tab == 0 ? widget.config['name'] : labels[tab]),
        actions: [
          if (tab == 0)
            IconButton(
              icon: const Icon(Icons.more_time),
              tooltip: s.punchStart,
              onPressed: () => showTeamForm(context, FormKind.live),
            ),
        ],
      ),
      body: ref
          .watch(teamProvider)
          .when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text(s.issue(e))),
            data: (data) => switch (tab) {
              0 => dashboard(data),
              1 => TeamCalendar(data, key: const ValueKey('calendar')),
              2 => TeamCalendar(data, key: const ValueKey('analytics'), analytics: true),
              _ => settings(data),
            },
          ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: ref.read(teamTabProvider.notifier).select,
        destinations: [
          for (var i = 0; i < 4; i++) NavigationDestination(icon: Icon(icons[i]), label: labels[i]),
        ],
      ),
    );
  }
}
