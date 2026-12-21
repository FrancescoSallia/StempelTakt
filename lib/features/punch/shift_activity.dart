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
    final data = punch == null
        ? null
        : {
            'start': punch.startedAt.millisecondsSinceEpoch,
            'category': strings.categoryLabel(punch.category),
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

  ref.listen(activePunchProvider, (_, __) => sync());
  ref.listen(settingsProvider, (_, __) => sync());
  final lifecycle = AppLifecycleListener(onResume: sync);
  ref.onDispose(lifecycle.dispose);
  sync();
});
