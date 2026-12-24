/// Schreibende Aktionen (Controller) – getrennt von den lesenden Providern.
library;

import '../core/models.dart';
import '../core/time_calculator.dart';
import '../data/app_database.dart';

/// Schnittstelle für Einstellungs-Änderungen (in Tests austauschbar).
abstract class SettingsActions {
  Future<void> setLanguage(AppLanguage language);
  Future<void> saveProfile(WorkProfile profile, double rate);
  Future<void> setHourlyRate(double rate);
  Future<void> setRounding(RoundingSettings rounding);
  Future<void> acceptConsent();
  Future<void> revokeConsent();
  Future<void> setMicrophoneEnabled(bool enabled);
  Future<void> setTourCompleted(bool completed);
}

/// Drift-Implementierung: liest immer den aktuellen Stand aus der DB,
/// ändert ein Feld und schreibt zurück (kein veralteter Zustand).
class DriftSettingsActions implements SettingsActions {
  DriftSettingsActions(this._db);
  final AppDatabase _db;

  /// Wendet die Änderung auf die zuletzt gelesenen Einstellungen an, damit
  /// ein einzelnes Formular die übrigen Felder nicht selbst mitführen muss.
  Future<void> _update(AppSettings Function(AppSettings current) change) =>
      _db.transaction(() async {
        // Änderungen aus mehreren Feldern dürfen einander nicht überschreiben.
        await _db.saveSettings(change(await _db.loadSettings()));
      });

  @override
  Future<void> saveProfile(WorkProfile profile, double rate) =>
      _update((s) => s.copyWith(profile: profile, hourlyRate: rate));

  @override
  Future<void> setLanguage(AppLanguage language) => _update((s) => s.copyWith(language: language));

  @override
  Future<void> setHourlyRate(double rate) =>
      _update((s) => s.copyWith(hourlyRate: rate < 0 ? 0 : rate));

  @override
  Future<void> setRounding(RoundingSettings rounding) =>
      _update((s) => s.copyWith(rounding: rounding.normalized()));

  @override
  Future<void> acceptConsent() => _update(
    (s) => s.copyWith(
      profile: s.profile.copyWith(setupPending: !s.tourCompleted),
      consent: s.consent.copyWith(
        agbAccepted: true,
        privacyAccepted: true,
        permissionsAccepted: true,
        acceptedAt: DateTime.now(),
      ),
    ),
  );

  /// Widerruf: Pflicht-Häkchen zurücksetzen (Schichten bleiben erhalten).
  @override
  Future<void> revokeConsent() =>
      _update((s) => s.copyWith(consent: const ConsentSettings(), tourCompleted: s.tourCompleted));

  @override
  Future<void> setMicrophoneEnabled(bool enabled) =>
      _update((s) => s.copyWith(consent: s.consent.copyWith(microphoneEnabled: enabled)));

  @override
  Future<void> setTourCompleted(bool completed) =>
      _update((s) => s.copyWith(tourCompleted: completed));
}

/// Aktionen rund um Schichten und die Stempel-Sitzung.
class ShiftActions {
  ShiftActions(this._db, {DateTime Function()? clock}) : _now = clock ?? DateTime.now;

  final AppDatabase _db;
  final DateTime Function() _now;

  /// Kürzeste gespeicherte Dauer beim Stempeln. Verhindert 0-Minuten-Einträge,
  /// wenn versehentlich doppelt getippt wird (Verhalten aus dem Prototyp).
  static const minimumPunchDuration = Duration(minutes: 1);

  // Zwei Buchungen können denselben Zeitstempel haben, etwa bei einer
  // grob auflösenden Geräteuhr. Der Zähler trennt sie im selben Prozess.
  static int _sequence = 0;
  String _newId() => 'shift-${_now().microsecondsSinceEpoch}-${_sequence++}';

  Future<void> startPunch(ShiftCategory category, {String company = ''}) async {
    final start = _now();
    final pay = (await _db.loadSettings()).pay;
    await _db.startPunch(
      ActivePunch(company: company, startedAt: start, category: category, pay: pay),
    );
  }

  Future<void> toggleBreak(ActivePunch active) => _db.toggleBreak(active, _now());

  /// Beendet die laufende Sitzung und speichert die Schicht.
  Future<ShiftEntry> stopPunch(ActivePunch active) async {
    final now = _now();
    if (now.isBefore(active.pausedAt ?? active.timerStart)) throw StateError("Gerätezeit prüfen");
    // Nur das Schichtende wird bei sehr kurzem Stempeln verschoben. Der
    // Erstellungszeitpunkt bleibt der tatsächliche Zeitpunkt des
    // Ausstempelns.
    final minimumEnd = active.startedAt.add(minimumPunchDuration);
    final end = active.pausedAt == null && active.breakSeconds == 0 && now.isBefore(minimumEnd)
        ? minimumEnd
        : now;
    final entry = ShiftEntry(
      id: _newId(),
      start: active.startedAt,
      breakSeconds: active.breaksAt(now),
      pay: active.pay,
      end: end,
      category: active.category,
      source: ShiftSource.punch,
      createdAt: now,
      company: active.company,
      note: active.note,
    );
    await _db.finishPunch(entry, active);
    return entry;
  }

  Future<void> addShift({
    required DateTime start,
    required DateTime end,
    required ShiftCategory category,
    required ShiftSource source,
    String company = '',
    String note = '',
    int overtimeMinutes = 0,
    int breakSeconds = 0,
  }) async {
    final pay = (await _db.loadSettings()).pay;
    await _db.insertShift(
      ShiftEntry(
        id: _newId(),
        start: start,
        pay: pay,
        overtimeMinutes: overtimeMinutes,
        breakSeconds: breakSeconds,
        end: end,
        category: category,
        source: source,
        createdAt: _now(),
        company: company,
        note: note,
      ),
    );
  }

  Future<void> updateShift(ShiftEntry shift) => _db.updateShift(shift);

  Future<void> deleteShift(String id) => _db.deleteShift(id);

  /// Hilfsfunktion für Editor/Sprachsteuerung: Ende aus Uhrzeit bestimmen.
  static DateTime endFor(DateTime start, int hour, int minute) =>
      resolveShiftEnd(start, hour, minute);
}
