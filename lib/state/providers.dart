/// Riverpod-Provider (ohne Code-Generierung).
///
/// Lesen:   settingsProvider, shiftsProvider, activePunchProvider, stringsProvider
/// Schreiben: settingsActionsProvider, shiftActionsProvider
library;

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/models.dart';
import '../data/app_database.dart';
import '../features/voice/speech_service.dart';
import '../l10n/app_strings.dart';
import 'controllers.dart';

/// Wird in `main()` mit der echten (bzw. in Tests mit einer In-Memory-) Datenbank überschrieben.
final databaseProvider = Provider<AppDatabase>(
  (ref) =>
      throw UnimplementedError('databaseProvider muss überschrieben werden.'),
);

final settingsProvider = StreamProvider<AppSettings>(
  (ref) => ref.watch(databaseProvider).watchSettings(),
);

final shiftsProvider = StreamProvider<List<ShiftEntry>>(
  (ref) => ref.watch(databaseProvider).watchShifts(),
);

final activePunchProvider = StreamProvider<ActivePunch?>(
  (ref) => ref.watch(databaseProvider).watchActivePunch(),
);

/// Aktuelle Einstellungen (Standardwerte, solange die DB noch lädt).
final currentSettingsProvider = Provider<AppSettings>(
  (ref) => ref.watch(settingsProvider).valueOrNull ?? const AppSettings(),
);

/// Alle Texte in der gewählten Sprache. Ändert sich die Sprache, baut die ganze App neu.
final stringsProvider = Provider<AppStrings>(
  (ref) => AppStrings.of(ref.watch(currentSettingsProvider).language),
);

final settingsActionsProvider = Provider<SettingsActions>(
  (ref) => DriftSettingsActions(ref.watch(databaseProvider)),
);

final shiftActionsProvider = Provider<ShiftActions>(
  (ref) => ShiftActions(ref.watch(databaseProvider)),
);

final speechServiceProvider = Provider<SpeechService>((ref) {
  final service = SpeechToTextService();
  ref.onDispose(service.dispose);
  return service;
});

// ── UI-Zustand ──────────────────────────────────────────────────────────

/// Ausgewählter Tab der Bottom-Navigation (0 Stempeln, 1 Kalender, 2 Auswertung, 3 Einstellungen).
class SelectedTab extends Notifier<int> {
  @override
  int build() => 0;
  void select(int index) => state = index;
}

final selectedTabProvider = NotifierProvider<SelectedTab, int>(SelectedTab.new);

/// Jede Erhöhung fordert an, die Fokus-Anleitung (erneut) abzuspielen.
class TourRequest extends Notifier<int> {
  @override
  int build() => 0;
  /// Jeder Aufruf erhöht den Zähler, damit auch zwei aufeinanderfolgende
  /// Anfragen eine neue Benachrichtigung auslösen.
  void request() => state++;
}

final tourRequestProvider = NotifierProvider<TourRequest, int>(TourRequest.new);

/// GlobalKeys der Elemente, die die Fokus-Anleitung hervorhebt.
class TourKeys {
  final punchButton = GlobalKey(debugLabel: 'tour-punch');
  final shifts = GlobalKey(debugLabel: 'tour-shifts');
  final voice = GlobalKey(debugLabel: 'tour-voice');
  final calendar = GlobalKey(debugLabel: 'tour-calendar');
  final analytics = GlobalKey(debugLabel: 'tour-analytics');
  final export = GlobalKey(debugLabel: 'tour-export');
  final rounding = GlobalKey(debugLabel: 'tour-rounding');
  final legalHelp = GlobalKey(debugLabel: 'tour-legal-help');

  GlobalKey forStep(TourStep step) => switch (step) {
    TourStep.punch => punchButton,
    TourStep.shifts => shifts,
    TourStep.voice => voice,
    TourStep.calendar => calendar,
    TourStep.analytics => analytics,
    TourStep.export => export,
    TourStep.rounding => rounding,
    TourStep.legalHelp => legalHelp,
  };

  /// Auf welchem Tab liegt das Ziel des Schrittes?
  /// Ordnet jedem Ziel den sichtbaren Tab zu. Die Indizes müssen zur
  /// Reihenfolge der Seiten im IndexedStack der HomeShell passen.
  int tabForStep(TourStep step) => switch (step) {
    TourStep.punch || TourStep.shifts || TourStep.voice => 0,
    TourStep.calendar => 1,
    TourStep.analytics || TourStep.export => 2,
    TourStep.rounding || TourStep.legalHelp => 3,
  };
}

final tourKeysProvider = Provider<TourKeys>((ref) => TourKeys());
