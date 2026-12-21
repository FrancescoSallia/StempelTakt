import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_strings.dart';
import '../../state/providers.dart';
import '../common/entry_field.dart';

/// Abbrechen, Zurück und ein geschlossenes Fenster liefern niemals true.
Future<void> confirmEraseData(BuildContext context, WidgetRef ref) async {
  final strings = ref.read(stringsProvider);
  final confirmed = await showEraseConfirmation(context, strings);
  if (confirmed != true || !context.mounted) return;
  final tabs = ref.read(selectedTabProvider.notifier);
  final messenger = ScaffoldMessenger.of(context);
  try {
    await ref.read(databaseProvider).eraseLocalData();
    tabs.select(0);
    messenger.clearSnackBars();
    await _removeShareCopies();
  } catch (_) {
    messenger.showSnackBar(SnackBar(content: Text(strings.errorGeneric)));
  }
}

Future<bool?> showEraseConfirmation(BuildContext context, AppStrings strings) {
  return showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (_) => _EraseDialog(strings),
  );
}

/// Das Druck-Plugin legt vor dem Teilen temporäre Kopien an. Nur eigene
/// Berichte im privaten Cache entfernen, niemals vom Nutzer gespeicherte PDFs.
Future<void> _removeShareCopies() async {
  if (!Platform.isAndroid && !Platform.isIOS) return;
  final temp = Directory.systemTemp;
  final folder = Platform.isAndroid ? Directory('${temp.path}/share') : temp;
  if (!await folder.exists()) return;
  await for (final file in folder.list(followLinks: false)) {
    final name = file.uri.pathSegments.last;
    if (file is File && name.startsWith('StempelTakt_') && name.endsWith('.pdf')) {
      await file.delete();
    }
  }
}

class _EraseDialog extends StatefulWidget {
  const _EraseDialog(this.strings);
  final AppStrings strings;

  @override
  State<_EraseDialog> createState() => _EraseDialogState();
}

class _EraseDialogState extends State<_EraseDialog> {
  final input = TextEditingController();

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.strings;
    return AlertDialog(
      scrollable: true,
      title: Text(s.eraseAll),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        Text(s.eraseWarning),
        const SizedBox(height: 16),
        Text(s.erasePrompt, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        EntryField(controller: input, label: s.eraseWord, onChanged: (_) => setState(() {})),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: Text(s.cancel)),
        FilledButton(
          key: const Key('erase-confirm'),
          style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
          onPressed: input.text == s.eraseWord ? () => Navigator.pop(context, true) : null,
          child: Text(s.eraseAll),
        ),
      ],
    );
  }
}
