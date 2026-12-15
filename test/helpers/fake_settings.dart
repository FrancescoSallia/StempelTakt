import 'dart:async';

import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/state/controllers.dart';

/// In-Memory-Ersatz für die Einstellungen (Widget-Tests ohne Datenbank).
class FakeSettingsActions implements SettingsActions {
  FakeSettingsActions([AppSettings initial = const AppSettings()]) : _current = initial;

  AppSettings _current;
  final _changes = StreamController<AppSettings>.broadcast();

  AppSettings get current => _current;

  /// Erst der aktuelle Stand, danach jede Änderung.
  Stream<AppSettings> stream() async* {
    // Ein Broadcast-Stream wiederholt ältere Ereignisse nicht. Neue
    // Abonnenten brauchen deshalb zuerst den aktuellen Stand.
    yield _current;
    yield* _changes.stream;
  }

  @override
  Future<void> saveProfile(WorkProfile profile, double rate) async =>
      _set(_current.copyWith(profile: profile, hourlyRate: rate));

  void _set(AppSettings s) {
    _current = s;
    _changes.add(s);
  }

  @override
  Future<void> setLanguage(AppLanguage language) async =>
      _set(_current.copyWith(language: language));

  @override
  Future<void> setHourlyRate(double rate) async => _set(_current.copyWith(hourlyRate: rate));

  @override
  Future<void> setRounding(RoundingSettings rounding) async =>
      _set(_current.copyWith(rounding: rounding));

  @override
  Future<void> acceptConsent() async => _set(
        _current.copyWith(
          profile: _current.profile.copyWith(setupPending: !_current.tourCompleted),
          consent: _current.consent.copyWith(
            agbAccepted: true,
            privacyAccepted: true,
            permissionsAccepted: true,
            acceptedAt: DateTime.now(),
          ),
        ),
      );

  @override
  Future<void> revokeConsent() async => _set(_current.copyWith(consent: const ConsentSettings()));

  @override
  Future<void> setMicrophoneEnabled(bool enabled) async => _set(
        _current.copyWith(
          consent: _current.consent.copyWith(microphoneEnabled: enabled),
        ),
      );

  @override
  Future<void> setTourCompleted(bool completed) async =>
      _set(_current.copyWith(tourCompleted: completed));
}
