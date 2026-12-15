import 'package:speech_to_text/speech_to_text.dart' as stt;

/// Warum die Spracherkennung nicht gestartet werden konnte.
enum SpeechFailure { none, permissionDenied, unavailable }

/// Abstraktion über die Spracherkennung – in Tests durch ein Fake ersetzbar.
abstract class SpeechService {
  SpeechFailure get lastFailure;
  bool get isListening;

  /// Fragt bei Bedarf die Berechtigung an. `false` = nicht nutzbar (siehe [lastFailure]).
  Future<bool> initialize();

  Future<void> startListening({
    required void Function(bool failed) onEnd,
    required String localeId,
    required void Function(String words, bool isFinal) onResult,
  });

  Future<void> stopListening();
  void dispose();
}

/// Umsetzung mit dem Paket `speech_to_text` (nutzt die Spracherkennung von Android/iOS).
class SpeechToTextService implements SpeechService {
  final stt.SpeechToText _speech = stt.SpeechToText();
  bool _ready = false;
  void Function(bool failed)? _onEnd;

  /// Der native Dienst meldet Fehler und Aufnahmeende unabhängig von
  /// listen(). Nur der aktuelle Dialog soll diese Ereignisse erhalten.
  void _finish(bool failed) {
    final callback = _onEnd;
    _onEnd = null;
    callback?.call(failed);
  }

  SpeechFailure _failure = SpeechFailure.none;

  @override
  SpeechFailure get lastFailure => _failure;

  @override
  bool get isListening => _speech.isListening;

  /// Merkt sich eine erfolgreiche Initialisierung. Nach einem Fehler prüft
  /// der nächste Versuch den Dienst erneut, etwa nach einer Änderung der
  /// Systemberechtigung.
  @override
  Future<bool> initialize() async {
    if (_ready) return true;
    try {
      _ready = await _speech.initialize(
        options: [stt.SpeechToText.androidNoBluetooth],
        onError: (_) => _finish(true),
        onStatus: (status) {
          if (status == stt.SpeechToText.doneStatus) _finish(false);
        },
      );
      if (_ready) {
        _failure = SpeechFailure.none;
      } else {
        // Auch mit erteilter Berechtigung kann der Sprachdienst fehlen.
        // Nur bei fehlender Freigabe soll die App auf die Einstellungen verweisen.
        _failure = await _speech.hasPermission
            ? SpeechFailure.unavailable
            : SpeechFailure.permissionDenied;
      }
    } catch (_) {
      _ready = false;
      _failure = SpeechFailure.unavailable;
    }
    return _ready;
  }

  @override
  Future<void> startListening({
    required void Function(bool failed) onEnd,
    required String localeId,
    required void Function(String words, bool isFinal) onResult,
  }) async {
    _onEnd = onEnd;
    await _speech.listen(
      // Zwischenergebnisse aktualisieren das Textfeld während des
      // Sprechens. Eine Sprechpause kann die Aufnahme vor der maximalen
      // Dauer beenden.
      listenOptions: stt.SpeechListenOptions(
          localeId: localeId,
          listenFor: const Duration(seconds: 30),
          pauseFor: const Duration(seconds: 4),
          partialResults: true,
          cancelOnError: true),
      onResult: (r) => onResult(r.recognizedWords, r.finalResult),
    );
  }

  @override
  Future<void> stopListening() async {
    if (!_ready) return;
    try {
      await _speech.stop();
    } catch (_) {
      _finish(true);
    }
  }

  @override
  void dispose() {
    _onEnd = null;
    if (_ready) _speech.cancel().catchError((Object _) {});
  }
}
