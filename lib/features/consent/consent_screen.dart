import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../../state/providers.dart';
import '../common/widgets.dart';
import '../legal/legal_sheet.dart';
import '../settings/language_selector.dart';

/// Pflicht-Zustimmung vor der ersten Nutzung.
///
/// Der „Weiter“-Button ist erst aktiv, wenn ALLE drei Häkchen gesetzt sind.
/// Die Sprache lässt sich schon hier umschalten, damit die Texte verständlich sind.
class ConsentScreen extends ConsumerStatefulWidget {
  const ConsentScreen({super.key});

  @override
  ConsumerState<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends ConsumerState<ConsentScreen> {
  bool _agb = false;
  bool _privacy = false;
  bool _permissions = false;
  bool _saving = false;

  bool get _allAccepted => _agb && _privacy && _permissions;

  /// Speichert die vollständige Zustimmung einmalig pro Bestätigung. Sobald
  /// die Datenbank die Änderung meldet, wechselt das Hauptwidget zur
  /// Startseite.
  Future<void> _continue() async {
    if (!_allAccepted || _saving) return;
    setState(() => _saving = true);
    // Speichert die Zustimmung inkl. Zeitstempel lokal; danach wechselt app.dart zur HomeShell.
    await ref.read(settingsActionsProvider).acceptConsent();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);

    Widget checkRow({
      required Key key,
      required bool value,
      required ValueChanged<bool> onChanged,
      required String label,
      required LegalTab tab,
    }) => Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 4, 8, 4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CheckboxListTile(
              key: key,
              value: value,
              onChanged: (v) => onChanged(v ?? false),
              controlAffinity: ListTileControlAffinity.leading,
              activeColor: AppColors.navy,
              title: Text(
                label,
                style: const TextStyle(fontSize: 14, height: 1.35),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => showLegalSheet(context, initialTab: tab),
                child: Text(s.consentRead),
              ),
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                children: [
                  const Align(
                    alignment: Alignment.centerRight,
                    child: LanguageSelector(compact: true),
                  ),
                  const SizedBox(height: 8),
                  const Center(child: BrandLogo(height: 72)),
                  const SizedBox(height: 20),
                  Text(
                    s.consentTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: AppColors.navy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    s.consentIntro,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.muted, height: 1.4),
                  ),
                  const SizedBox(height: 20),
                  checkRow(
                    key: const Key('consent-agb'),
                    value: _agb,
                    onChanged: (v) => setState(() => _agb = v),
                    label: s.consentAgbCheck,
                    tab: LegalTab.agb,
                  ),
                  const SizedBox(height: 10),
                  checkRow(
                    key: const Key('consent-privacy'),
                    value: _privacy,
                    onChanged: (v) => setState(() => _privacy = v),
                    label: s.consentPrivacyCheck,
                    tab: LegalTab.privacy,
                  ),
                  const SizedBox(height: 10),
                  checkRow(
                    key: const Key('consent-permissions'),
                    value: _permissions,
                    onChanged: (v) => setState(() => _permissions = v),
                    label: s.consentPermissionsCheck,
                    tab: LegalTab.store,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!_allAccepted)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        s.consentMissingHint,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      key: const Key('consent-continue'),
                      // null = deaktiviert, bis alle Häkchen gesetzt sind.
                      onPressed: _allAccepted && !_saving ? _continue : null,
                      child: Text(s.consentContinue),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
