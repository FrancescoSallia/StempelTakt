import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models.dart';
import '../../state/providers.dart';

/// Umschalter Deutsch / English. Die Sprache wird sofort lokal gespeichert
/// (Drift) und gilt damit auch beim nächsten App-Start.
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key, this.compact = false});

  /// `compact` = kleinere Variante für den Consent-Screen.
  final bool compact;

  /// Eigenbezeichnungen der Sprachen (bewusst nicht übersetzt).
  static const _names = {AppLanguage.de: 'Deutsch', AppLanguage.en: 'English'};

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(currentSettingsProvider).language;
    return SegmentedButton<AppLanguage>(
      key: const Key('language-selector'),
      showSelectedIcon: false,
      style: compact
          ? const ButtonStyle(visualDensity: VisualDensity.compact)
          : null,
      segments: [
        for (final l in AppLanguage.values)
          ButtonSegment(value: l, label: Text(_names[l]!)),
      ],
      selected: {current},
      onSelectionChanged: (set) =>
          ref.read(settingsActionsProvider).setLanguage(set.first),
    );
  }
}
