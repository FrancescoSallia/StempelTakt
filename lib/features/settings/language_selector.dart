import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models.dart';
import '../../state/providers.dart';

/// Umschalter Deutsch / English / Italiano. Die Sprache wird sofort lokal gespeichert
/// (Drift) und gilt damit auch beim nächsten App-Start.
class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key, this.compact = false});

  /// `compact` = kleinere Variante für den Consent-Screen.
  final bool compact;

  /// Eigenbezeichnungen der Sprachen (bewusst nicht übersetzt).
  static const _names = {
    AppLanguage.de: 'Deutsch',
    AppLanguage.en: 'English',
    AppLanguage.it: 'Italiano'
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final current = ref.watch(currentSettingsProvider).language;
    return SegmentedButton<AppLanguage>(
      key: const Key('language-selector'),
      showSelectedIcon: false,
      style: compact ? const ButtonStyle(visualDensity: VisualDensity.compact) : null,
      segments: [
        for (final l in AppLanguage.values)
          ButtonSegment(value: l, label: FittedBox(fit: BoxFit.scaleDown, child: Text(_names[l]!))),
      ],
      selected: {current},
      onSelectionChanged: (set) => ref.read(settingsActionsProvider).setLanguage(set.first),
    );
  }
}
