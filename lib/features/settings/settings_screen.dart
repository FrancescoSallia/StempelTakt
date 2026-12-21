import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../app_theme.dart';
import '../../core/formatters.dart';
import '../../core/models.dart';
import '../../core/time_calculator.dart';
import '../../state/providers.dart';
import '../common/widgets.dart';
import '../legal/legal_sheet.dart';
import 'language_selector.dart';
import 'erase_data.dart';
import 'profile_screen.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  String _version = '';

  @override
  void initState() {
    super.initState();
    PackageInfo.fromPlatform().then((info) {
      if (mounted) {
        setState(() => _version = '${info.version} (${info.buildNumber})');
      }
    }).catchError((_) {});
  }

  /// Setzt nach Bestätigung die Zustimmung zurück. Die App zeigt daraufhin
  /// wieder die Einwilligung an und behält die erfassten Schichten.
  Future<void> _revoke() async {
    final s = ref.read(stringsProvider);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(s.revokeTitle),
        content: Text(s.revokeBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(s.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(s.revokeConsent),
          ),
        ],
      ),
    );
    if (ok == true) await ref.read(settingsActionsProvider).revokeConsent();
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final settings = ref.watch(currentSettingsProvider);
    final actions = ref.read(settingsActionsProvider);
    final keys = ref.watch(tourKeysProvider);
    final lang = settings.language;
    final rounding = settings.rounding;

    // Die Beispiele nutzen dieselben Rundungs- und Verdienstfunktionen wie
    // echte Schichten, ohne dafür einen Eintrag anzulegen.
    String preview(int minutes) {
      final r = roundWorkedMinutes(minutes, rounding);
      final hours = r.minutes / 60;
      final pay = earningsInMinorUnits(r.minutes, settings.hourlyRate, settings.profile.currency) /
          settings.profile.currency.scale;
      return '${s.previewMinutes(minutes)} → ${formatHoursDecimal(hours, lang)} × '
          '${formatCurrency(settings.hourlyRate, lang, settings.profile.currency)} = ${formatCurrency(pay, lang, settings.profile.currency)}';
    }

    Widget consentRow(bool ok, String label) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Row(
            children: [
              Icon(
                ok ? Icons.check_circle : Icons.cancel_outlined,
                size: 20,
                color: ok ? AppColors.navy : AppColors.muted,
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(label, style: const TextStyle(fontSize: 14))),
            ],
          ),
        );

    final consent = settings.consent;

    return Scaffold(
      appBar: AppBar(title: Text(s.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ── Sprache & Hilfe (Ziel der Tour: „Sprache, Rechtliches & Hilfe“) ──
          Container(
            key: keys.legalHelp,
            child: SectionCard(
              title: s.languageSection,
              subtitle: s.languageHelp,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    width: double.infinity,
                    child: LanguageSelector(),
                  ),
                  const Divider(height: 28),
                  Text(
                    s.helpSection,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    s.replayTourHelp,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    key: const Key('replay-tour'),
                    onPressed: () => ref.read(tourRequestProvider.notifier).request(),
                    icon: const Icon(Icons.play_circle_outline),
                    label: Text(s.replayTour),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // ── Stundensatz & Rundung ──
          Container(
            key: keys.rounding,
            child: SectionCard(
              title: s.rateSection,
              subtitle: s.rateHelp,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      [
                        if (settings.profile.name.isNotEmpty) settings.profile.name,
                        formatCurrency(settings.hourlyRate, lang, settings.profile.currency),
                        if (settings.profile.rateType != RateType.neutral)
                          s.rateTypeLabel(settings.profile.rateType),
                      ].join(' · '),
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  if (settings.profile.companies.isNotEmpty)
                    Text(settings.profile.companies.join(' · ')),
                  Text(settings.profile.categories.map(s.categoryLabel).join(' · ')),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    key: const Key('edit-profile'),
                    onPressed: () => Navigator.push(
                        context, MaterialPageRoute<void>(builder: (_) => const ProfileScreen())),
                    icon: const Icon(Icons.edit_outlined),
                    label: Text(s.profileEdit),
                  ),
                  const Divider(height: 28),
                  Text(
                    s.roundingSection,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  for (final mode in RoundingMode.values)
                    ListTile(
                      key: Key('rounding-${mode.name}'),
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      title: Text(
                        s.roundingModeLabel(mode),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      subtitle: Text(s.roundingModeDescription(mode)),
                      trailing: rounding.mode == mode
                          ? const Icon(
                              Icons.radio_button_checked,
                              color: AppColors.navy,
                            )
                          : const Icon(
                              Icons.radio_button_unchecked,
                              color: AppColors.muted,
                            ),
                      onTap: () => actions.setRounding(rounding.copyWith(mode: mode)),
                    ),
                  if (rounding.mode != RoundingMode.none) ...[
                    const SizedBox(height: 12),
                    Text(
                      s.roundingIntervalTitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.muted,
                      ),
                    ),
                    const SizedBox(height: 6),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<int>(
                        showSelectedIcon: false,
                        segments: [
                          for (final i in RoundingSettings.allowedIntervals)
                            ButtonSegment(
                              value: i,
                              label: Text(s.intervalOption(i)),
                            ),
                        ],
                        selected: {rounding.intervalMinutes},
                        // Bei Intervallwechsel Schwelle auf die Hälfte setzen (z. B. 30 → 15).
                        onSelectionChanged: (set) => actions.setRounding(
                          rounding.copyWith(
                            intervalMinutes: set.first,
                            // Bei einem neuen Intervall beginnt die Schwelle
                            // wieder bei der halben Blocklänge.
                            thresholdMinutes: set.first ~/ 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                  if (rounding.mode == RoundingMode.threshold) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            s.thresholdTitle,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.muted,
                            ),
                          ),
                        ),
                        Text(
                          s.thresholdValue(rounding.thresholdMinutes),
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: AppColors.navy,
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      key: const Key('threshold-slider'),
                      min: 1,
                      max: rounding.intervalMinutes.toDouble(),
                      divisions: rounding.intervalMinutes > 1 ? rounding.intervalMinutes - 1 : null,
                      value:
                          rounding.thresholdMinutes.clamp(1, rounding.intervalMinutes).toDouble(),
                      onChanged: (v) => actions.setRounding(
                        rounding.copyWith(thresholdMinutes: v.round()),
                      ),
                    ),
                    Text(
                      s.thresholdHelp(
                        rounding.intervalMinutes,
                        rounding.thresholdMinutes,
                      ),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.previewTitle,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.muted,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          preview(30),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          preview(77),
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // ── Rechtliches & Zustimmung (jederzeit einsehbar) ──
          SectionCard(
            title: s.complianceSection,
            subtitle: s.complianceIntro,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                consentRow(consent.agbAccepted, s.consentAgbItem),
                consentRow(consent.privacyAccepted, s.consentPrivacyItem),
                consentRow(
                  consent.permissionsAccepted,
                  s.consentPermissionsItem,
                ),
                if (consent.acceptedAt != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      s.consentAcceptedOn(
                        s.formatDateTime(consent.acceptedAt!),
                      ),
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.muted,
                      ),
                    ),
                  ),
                const Divider(height: 24),
                SwitchListTile(
                  key: const Key('mic-switch'),
                  contentPadding: EdgeInsets.zero,
                  activeThumbColor: AppColors.navy,
                  title: Text(
                    s.microphoneToggle,
                    style: const TextStyle(fontSize: 14),
                  ),
                  subtitle: Text(s.microphoneToggleHelp),
                  value: consent.microphoneEnabled,
                  onChanged: actions.setMicrophoneEnabled,
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  key: const Key('view-legal'),
                  onPressed: () => showLegalSheet(context),
                  icon: const Icon(Icons.description_outlined),
                  label: Text(s.viewLegal),
                ),
                const SizedBox(height: 8),
                TextButton(
                  key: const Key('revoke-consent'),
                  onPressed: _revoke,
                  child: Text(
                    s.revokeConsent,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: s.eraseAll,
            child: OutlinedButton.icon(
              key: const Key('erase-data'),
              onPressed: () => confirmEraseData(context, ref),
              style: OutlinedButton.styleFrom(foregroundColor: Theme.of(context).colorScheme.error),
              icon: const Icon(Icons.delete_forever_outlined),
              label: Text(s.eraseAll),
            ),
          ),
          const SizedBox(height: 12),
          SectionCard(
            title: s.aboutSection,
            child: Row(
              children: [
                const BrandLogo(height: 44, markOnly: true),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'StempelTakt',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        s.appTagline,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 13,
                        ),
                      ),
                      if (_version.isNotEmpty)
                        Text(
                          '${s.versionLabel} $_version',
                          style: const TextStyle(
                            color: AppColors.muted,
                            fontSize: 12,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
