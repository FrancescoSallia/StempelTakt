import '../team/team_state.dart';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/formatters.dart';
import '../../state/providers.dart';

const _channel = MethodChannel('stempeltakt/shift');

/// Erst ein geladener Datenbankstand darf die Anzeige beenden. Während des
/// App-Starts heißt ein noch fehlender Wert nicht, dass die Schicht beendet ist.
final shiftActivityProvider = Provider.autoDispose<void>((ref) {
  Future<void> pending = Future.value();

  void sync() {
    final active = ref.read(activePunchProvider);
    final settings = ref.read(settingsProvider);
    if (!active.hasValue || !settings.hasValue) return;
    final punch = active.requireValue;
    final strings = ref.read(stringsProvider);
    final business = ref.read(businessProvider);
    if (!business.hasValue) return;
    final team = ref.read(displayedTeamProvider);
    final showTeam = business.valueOrNull?.enabled == true;
    if (showTeam && team == null) return;
    // Nur anonyme Anzahlen und die Dauer seit dem frühesten Start
    // verlassen die App. Pausen und Löhne bleiben personenbezogen intern.
    final activeTeam = team?.active.values;
    final count = activeTeam?.length ?? 0;
    final breaks = activeTeam?.where((w) => w.paused).length ?? 0;
    final data = showTeam && count > 0
        ? {
            'start': activeTeam!.map((w) => w.row.start).reduce((a, b) => a < b ? a : b),
            'category': 'Team · ${count - breaks} ${strings.active}',
            'since': '${strings.pause} · $breaks',
          }
        : showTeam || punch == null
        ? null
        : {
            'start': punch.startedAt.millisecondsSinceEpoch,
            // Der sichtbare Beginn bleibt echt. Nur die Systemuhr wird
            // um abgeschlossene Pausen verschoben oder als Text angehalten.
            if (punch.breakSeconds > 0) 'timerStart': punch.timerStart.millisecondsSinceEpoch,
            if (punch.pausedAt != null) 'frozen': formatElapsed(punch.workedAt(punch.pausedAt!)),
            'category': punch.pausedAt == null
                ? strings.categoryLabel(punch.category)
                : '${strings.pause} · ${strings.categoryLabel(punch.category)}',
            'since': strings.punchRunningSince(formatTimeHm(punch.startedAt)),
          };

    // Die Plattformen arbeiten asynchron. Ein schnelles Ausstempeln muss auf
    // den Start warten, damit keine verwaiste Anzeige zurückbleibt.
    pending = pending.then((_) async {
      try {
        await _channel.invokeMethod<void>('sync', data);
      } on PlatformException catch (error) {
        debugPrint('Live-Aktivität nicht verfügbar: ${error.code}');
      } on MissingPluginException {
        // Ohne native Erweiterung bleibt die lokale Zeiterfassung verfügbar.
      }
    });
  }

  ref.listen(businessProvider, (_, __) => sync());
  ref.listen(displayedTeamProvider, (_, __) => sync());
  ref.listen(activePunchProvider, (_, __) => sync());
  ref.listen(settingsProvider, (_, __) => sync());
  final lifecycle = AppLifecycleListener(onResume: sync);
  ref.onDispose(lifecycle.dispose);
  sync();
});
