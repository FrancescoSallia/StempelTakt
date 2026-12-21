import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../common/entry_field.dart';
import '../common/widgets.dart';
import '../../core/models.dart';
import '../../core/formatters.dart';
import '../../core/voice_parser.dart';
import '../../state/providers.dart';
import '../shifts/shift_editor_sheet.dart';
import 'speech_service.dart';

/// Öffnet die Sprachsteuerung. Schlägt die Auswertung fehl, kann der Nutzer
/// „Manuell eintragen“ wählen – dann öffnet sich der Schicht-Editor (Fallback).
Future<void> showVoiceSheet(BuildContext context) async {
  final fallbackDate = await showModalBottomSheet<DateTime>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    builder: (_) => const VoiceSheet(),
  );
  if (fallbackDate != null && context.mounted) {
    await showShiftEditor(context, initialDate: fallbackDate);
  }
}

class VoiceSheet extends ConsumerStatefulWidget {
  const VoiceSheet({super.key});

  @override
  ConsumerState<VoiceSheet> createState() => _VoiceSheetState();
}

class _VoiceSheetState extends ConsumerState<VoiceSheet> {
  final _controller = TextEditingController();
  final _note = TextEditingController();
  late final SpeechService _speech;
  bool _busy = false;
  bool _listening = false;
  int _session = 0;

  @override
  void initState() {
    super.initState();
    // In dispose darf der bereits abgemeldete WidgetRef nicht mehr lesen.
    _speech = ref.read(speechServiceProvider);
  }

  String _company = '';
  VoiceParseResult? _result;
  String? _error;

  @override
  void dispose() {
    _session++;
    if (_listening || _speech.isListening) _speech.stopListening();
    _note.dispose();
    _controller.dispose();
    super.dispose();
  }

  /// Fragt – falls noch nicht erteilt – die optionale Mikrofon-Freigabe ab.
  Future<bool> _ensureMicConsent() async {
    if (ref.read(currentSettingsProvider).consent.microphoneEnabled) {
      return true;
    }
    final s = ref.read(stringsProvider);
    final allowed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.micConsentTitle),
        content: Text(s.micConsentBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(s.micConsentDeny),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(s.micConsentAllow),
          ),
        ],
      ),
    );
    if (!mounted) return false;
    if (allowed == true) {
      await ref.read(settingsActionsProvider).setMicrophoneEnabled(true);
    }
    return allowed == true;
  }

  /// Prüft zuerst die Zustimmung in der App und danach den Sprachdienst des
  /// Geräts. Während der Aufnahme zeigt derselbe Knopf die Stoppfunktion an.
  Future<void> _toggleListening() async {
    if (_busy) return;
    setState(() => _busy = true);
    try {
      await _changeRecording();
    } catch (_) {
      if (mounted) {
        setState(() {
          _listening = false;
          _error = ref.read(stringsProvider).voiceUnavailable;
        });
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  /// Während der Berechtigungsabfrage kann der Dialog geschlossen werden.
  /// Späte Ergebnisse einer früheren Aufnahme dürfen keine Eingaben ersetzen.
  Future<void> _changeRecording() async {
    final speech = _speech;
    final s = ref.read(stringsProvider);

    if (_listening) {
      await speech.stopListening();
      if (mounted) setState(() => _listening = false);
      return;
    }
    if (!await _ensureMicConsent() || !mounted) return;

    final ready = await speech.initialize();
    if (!mounted) return;
    if (!ready) {
      // Fallback: Hinweis anzeigen, Eintippen und manuelle Eingabe bleiben möglich.
      setState(
        () => _error = speech.lastFailure == SpeechFailure.permissionDenied
            ? s.voicePermissionDenied
            : s.voiceUnavailable,
      );
      return;
    }

    final language = ref.read(currentSettingsProvider).language;
    setState(() {
      _listening = true;
      _error = null;
      _result = null;
    });
    final session = ++_session;
    await speech.startListening(
      onEnd: (failed) {
        if (!mounted || session != _session) return;
        setState(() {
          _listening = false;
          if (failed) _error = s.voiceUnavailable;
        });
      },
      localeId: switch (language) {
        AppLanguage.de => 'de_DE',
        AppLanguage.en => 'en_US',
        AppLanguage.it => 'it_IT'
      },
      onResult: (words, isFinal) {
        if (!mounted || session != _session) return;
        _controller.text = words.isEmpty ? '' : words[0].toUpperCase() + words.substring(1);
        // Zwischenergebnisse können sich noch ändern. Erst den
        // abgeschlossenen Satz automatisch als Schicht auswerten.
        if (isFinal) {
          setState(() => _listening = false);
          _interpret();
        } else {
          setState(() {});
        }
      },
    );
    if (!mounted && speech.isListening) await speech.stopListening();
  }

  /// Prüft gesprochene und eingetippte Befehle auf demselben Weg. Das
  /// Ergebnis dient zunächst nur als Vorschau oder als lokalisierter
  /// Fehlerhinweis.
  void _interpret() {
    final s = ref.read(stringsProvider);
    final result =
        parseVoiceCommand(_controller.text, profile: ref.read(currentSettingsProvider).profile);
    setState(() {
      _company = result.company;
      _result = result;
      _error = result.success ? null : s.voiceError(result.error!);
    });
  }

  /// Speichert den bestätigten Vorschlag nur mit der eingegebenen Notiz. Der Dialog
  /// schließt erst nach dem Schreiben in die Datenbank.
  Future<void> _confirm() async {
    final result = _result;
    if (result == null || !result.success) return;
    final s = ref.read(stringsProvider);
    await ref.read(shiftActionsProvider).addShift(
          start: result.start,
          end: result.end,
          company: _company,
          category: result.category,
          overtimeMinutes: result.overtimeMinutes,
          source: ShiftSource.voice,
          note: _note.text.trim(),
        );
    if (!mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger.showSnackBar(SnackBar(content: Text(s.shiftSavedMessage)));
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final companies = ref.watch(currentSettingsProvider).profile.companies;
    final result = _result;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        0,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.voiceTitle,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.navy,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              s.voiceIdleHint,
              style: const TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 4),
            Text(
              '„${companies.isEmpty ? s.voiceExample : s.companyExample(companies.first)}“',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 16),
            Center(
              child: Column(
                children: [
                  IconButton.filled(
                    key: const Key('voice-mic'),
                    iconSize: 40,
                    padding: const EdgeInsets.all(20),
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.navy,
                    ),
                    onPressed: _busy ? null : _toggleListening,
                    tooltip: _listening ? s.voiceStopListening : s.voiceStartListening,
                    icon: Icon(
                      _listening ? Icons.stop_rounded : Icons.mic,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    _listening ? s.voiceListening : s.voiceStartListening,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            EntryField(
              key: const Key('voice-text'),
              controller: _controller,
              maxLines: 3,
              enabled: !_listening,
              label: _controller.text.isEmpty ? s.voiceTypeHint : s.voiceHeard,
              onChanged: (_) => setState(() {
                _session++;
                _result = null;
                _error = null;
              }),
              onSubmitted: (_) => _interpret(),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                key: const Key('voice-interpret'),
                onPressed: _listening ? null : _interpret,
                child: Text(s.voiceInterpret),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            if (result != null && result.success) ...[
              const SizedBox(height: 12),
              CompanyPicker(
                  companies: companies,
                  value: _company,
                  onChanged: (v) => setState(() => _company = v ?? '')),
              EntryField(controller: _note, label: s.editorNote, maxLines: 3),
              const SizedBox(height: 12),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Text(
                  '${s.voiceRecognized(result)}\n${s.overtimeLabel}: ${formatMinutesAsClock(result.overtimeMinutes)}',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: AppColors.navy,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    key: const Key('voice-manual'),
                    // Fallback: Datum (falls erkannt) an den manuellen Editor übergeben.
                    onPressed: () => Navigator.pop(context, result?.date ?? DateTime.now()),
                    child: Text(s.voiceEnterManually),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton(
                    key: const Key('voice-confirm'),
                    onPressed: result != null && result.success ? _confirm : null,
                    child: Text(s.voiceConfirm),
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
