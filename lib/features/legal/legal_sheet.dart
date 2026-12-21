import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app_theme.dart';
import '../../state/providers.dart';

/// Reiter im Rechtliches-Dialog.
enum LegalTab { privacy, agb, store }

/// Zeigt Datenschutz, AGB und Store-Hinweise (Sprache = aktuelle App-Sprache).
/// Wird sowohl auf dem Consent-Screen als auch in den Einstellungen genutzt.
Future<void> showLegalSheet(BuildContext context, {LegalTab initialTab = LegalTab.privacy}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    useSafeArea: true,
    backgroundColor: Colors.white,
    builder: (_) =>
        FractionallySizedBox(heightFactor: 0.92, child: LegalSheet(initialTab: initialTab)),
  );
}

class LegalSheet extends ConsumerWidget {
  const LegalSheet({super.key, this.initialTab = LegalTab.privacy});

  final LegalTab initialTab;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(stringsProvider);

    // Die erste Zeile jedes übersetzten Abschnitts ist seine Überschrift.
    // So bleiben die Texte auch für die Navigation mit Screenreadern gegliedert.
    Widget section(String text) {
      final split = text.indexOf('\n');
      return Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (split > 0) ...[
              Semantics(
                header: true,
                child: Text(
                  text.substring(0, split),
                  style: Theme.of(context).textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w700, color: AppColors.navy),
                ),
              ),
              const SizedBox(height: 8),
            ],
            Text(text.substring(split + 1), style: const TextStyle(height: 1.5)),
          ],
        ),
      );
    }

    Widget document(String heading, List<String> paragraphs) => ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      children: [
        Text(
          heading,
          style: Theme.of(context).textTheme.titleLarge
              ?.copyWith(fontWeight: FontWeight.w800, color: AppColors.navy),
        ),
        const SizedBox(height: 12),
        for (final p in paragraphs) section(p),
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
                TextButton(onPressed: () => Navigator.pop(context), child: Text(s.close)),
              ],
            ),
          ),
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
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
