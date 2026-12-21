import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/features/settings/profile_screen.dart';
import 'package:stempeltakt/features/voice/speech_service.dart';
import 'package:stempeltakt/features/voice/voice_sheet.dart';
import 'package:stempeltakt/state/providers.dart';

import '../helpers/fake_settings.dart';

/// Simuliert eine späte Rückmeldung der Plattform nach Schließen des Dialogs.
class TestSpeech implements SpeechService {
  @override
  bool isListening = false;
  bool fail = false;
  @override
  SpeechFailure get lastFailure => SpeechFailure.none;
  late void Function(String, bool) reply;
  @override
  Future<bool> initialize() async => true;
  @override
  Future<void> startListening(
      {required String localeId,
      required void Function(String, bool) onResult,
      required void Function(bool) onEnd}) async {
    if (fail) throw StateError('Dienst nicht verfügbar');
    reply = onResult;
    isListening = true;
  }

  @override
  Future<void> stopListening() async {
    isListening = false;
  }

  @override
  void dispose() {}
}

void main() {
  for (final skip in [true, false]) {
    testWidgets('Einrichtung mit Cent-Eingabe und Großschreibung, überspringen = $skip',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final fake = FakeSettingsActions(const AppSettings(profile: WorkProfile(setupPending: true)));
      await tester.pumpWidget(ProviderScope(overrides: [
        currentSettingsProvider.overrideWithValue(fake.current),
        settingsActionsProvider.overrideWithValue(fake),
      ], child: const MaterialApp(home: ProfileScreen(setup: true))));
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), 'anna');
      await tester.enterText(fields.at(1), '1550');
      await tester.pumpAndSettle();
      expect(find.text('15,50'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.keyboard_hide_outlined).at(1));
      await tester.pumpAndSettle();
      expect(tester.testTextInput.isVisible, isFalse);
      final companyField = find.widgetWithText(TextField, 'Unternehmen');
      await tester.scrollUntilVisible(companyField, 240, scrollable: find.byType(Scrollable).first);
      await tester.enterText(companyField, 'café Hafen');
      await tester.pumpAndSettle();
      final button = find.byKey(Key(skip ? 'setup-skip' : 'profile-save'));
      await tester.scrollUntilVisible(button, 260, scrollable: find.byType(Scrollable).first);
      await tester.tap(button);
      await tester.pump();
      expect(fake.current.profile.companies, skip ? isEmpty : equals(['Café Hafen']));
      expect(fake.current.profile.name, skip ? '' : 'Anna');
      expect(fake.current.profile.setupPending, isFalse);
      expect(fake.current.hourlyRate, skip ? 15 : 15.5);
    });
  }

  testWidgets('Eigene Schichtart anlegen und umbenennen', (tester) async {
    final fake = FakeSettingsActions();
    await tester.pumpWidget(ProviderScope(overrides: [
      currentSettingsProvider.overrideWithValue(fake.current),
      settingsActionsProvider.overrideWithValue(fake),
    ], child: const MaterialApp(home: ProfileScreen(setup: true))));
    final button = find.byKey(const Key('profile-save'));
    await tester.scrollUntilVisible(button, 260, scrollable: find.byType(Scrollable).first);
    final field = find.byType(TextField).last;
    await tester.enterText(field, 'service');
    await tester.tap(find.text('Hinzufügen'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byIcon(Icons.edit_outlined));
    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    await tester.enterText(field, 'abendservice');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();
    await tester.tap(button);
    await tester.pump();
    expect(fake.current.profile.categories.last.label, 'Abendservice');
    expect(fake.current.profile.categories, isNot(contains(ShiftCategory.custom('Service'))));
  });

  for (final fail in [true, false]) {
    testWidgets('Sprachdialog bei Plattformfehler oder spätem Ergebnis, Fehler = $fail',
        (tester) async {
      await tester.binding.setSurfaceSize(const Size(360, 740));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final speech = TestSpeech()..fail = fail;
      await tester.pumpWidget(ProviderScope(overrides: [
        currentSettingsProvider.overrideWithValue(
            const AppSettings(consent: ConsentSettings(microphoneEnabled: true))),
        speechServiceProvider.overrideWithValue(speech),
      ], child: const MaterialApp(home: Scaffold(body: VoiceSheet()))));
      await tester.tap(find.byKey(const Key('voice-mic')));
      await tester.pumpAndSettle();
      expect(speech.isListening, !fail);
      if (fail) {
        await tester.enterText(find.byType(TextField).first, 'heute 9 bis 17');
        await tester.tap(find.byKey(const Key('voice-interpret')));
        await tester.pumpAndSettle();
        expect(find.byType(TextField), findsNWidgets(2));
        await tester.tap(find.byIcon(Icons.cancel_outlined).first);
        await tester.pumpAndSettle();
        expect(find.byType(TextField), findsOneWidget);
      }
      await tester.pumpWidget(const SizedBox());
      if (!fail) speech.reply('heute 9 bis 17', true);
      expect(speech.isListening, isFalse);
      expect(tester.takeException(), isNull);
    });
  }
}
