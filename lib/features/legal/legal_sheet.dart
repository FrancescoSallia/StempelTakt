import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../../state/providers.dart';

/// Reiter im Rechtliches-Dialog.
enum LegalTab { privacy, agb, store }

/// Zeigt Datenschutz, AGB und Store-Hinweise (Sprache = aktuelle App-Sprache).
/// Wird sowohl auf dem Consent-Screen als auch in den Einstellungen genutzt.
Future<void> showLegalSheet(
  BuildContext context, {
  LegalTab initialTab = LegalTab.privacy,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    builder: (_) => FractionallySizedBox(
      heightFactor: 0.92,
      child: LegalSheet(initialTab: initialTab),
    ),
  );
}

class LegalSheet extends ConsumerWidget {
  const LegalSheet({super.key, this.initialTab = LegalTab.privacy});

  final LegalTab initialTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);

    Widget document(String heading, List<String> paragraphs) => ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      children: [
        Text(
          heading,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.w800, color: AppColors.navy),
        ),
        const SizedBox(height: 12),
        for (final p in paragraphs)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text(p, style: const TextStyle(height: 1.5)),
          ),
      ],
    );

    return DefaultTabController(
      length: LegalTab.values.length,
      // Die Reihenfolge der Reiter und ihrer Inhalte muss der von LegalTab
      // entsprechen, damit ein Direktaufruf das richtige Dokument öffnet.
      initialIndex: initialTab.index,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    s.legalTitle,
                    style: Theme.of(context).textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(s.close),
                ),
              ],
            ),
          ),
          TabBar(
            labelColor: AppColors.navy,
            indicatorColor: AppColors.navy,
            tabs: [
              Tab(text: s.legalTabPrivacy),
              Tab(text: s.legalTabAgb),
              Tab(text: s.legalTabStore),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                document(s.privacyHeading, s.privacyParagraphs),
                document(s.agbHeading, s.agbParagraphs),
                document(s.storeHeading, s.storeParagraphs),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
