import 'dart:convert';
import 'dart:isolate';
import 'dart:math';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pointycastle/export.dart' hide State;

import '../../data/app_database.dart';
import '../../data/team_store.dart';
import '../../l10n/app_strings.dart';
import 'team_state.dart';

/// Dateiformat STT1, Salt (16 Byte), Nonce (12 Byte), verschlüsselte
/// Daten mit GCM-Prüfwert. Der Schlüssel verlässt den Isolate nicht.
Uint8List protectTeam(Uint8List input, String password, bool encrypt) {
  final magic = utf8.encode('STT1');
  final random = Random.secure();
  if (!encrypt && (input.length < 48 || ascii.decode(input.sublist(0, 4)) != 'STT1')) {
    throw const FormatException();
  }
  final header = encrypt
      ? Uint8List.fromList([...magic, for (int i = 0; i < 28; i++) random.nextInt(256)])
      : input.sublist(0, 32);
  final kdf = Scrypt()..init(ScryptParameters(16384, 8, 2, 32, header.sublist(4, 20)));
  final key = kdf.process(utf8.encode(password));
  final cipher = GCMBlockCipher(AESEngine())
    ..init(encrypt, AEADParameters(KeyParameter(key), 128, header.sublist(20), header));
  final data = cipher.process(encrypt ? input : input.sublist(32));
  return encrypt ? Uint8List.fromList([...header, ...data]) : data;
}

Future<Uint8List> teamSnapshot(AppDatabase db) => db.transaction(
  () async => utf8.encode(
    jsonEncode({
      'business': (await db.select(db.businessRows).getSingle()).toJson(),
      'employees': await db.select(db.employeeRows).get(),
      'rates': await db.select(db.employeeRateRows).get(),
      'shifts': await db.select(db.teamShiftRows).get(),
      'breaks': await db.select(db.teamBreakRows).get(),
      'changes': await db.select(db.shiftChangeRows).get(),
    }),
  ),
);

/// Nur ein leerer Betrieb darf importieren. Auch ein Fehler in der
/// letzten Zeile lässt die bisherige Konfiguration unangetastet.
Future<void> restoreTeam(AppDatabase db, Uint8List bytes) => db.transaction(() async {
  if ((await db.select(db.employeeRows).get()).isNotEmpty) throw TeamError.conflict;
  final raw = decodeFields(utf8.decode(bytes));
  final business = BusinessRow.fromJson(raw['business']);
  final config = decodeFields(business.config);
  final target = await db.select(db.businessRows).getSingle();
  config['locked'] = decodeFields(target.config)['locked'] ?? false;
  await TeamStore(db).configure(config);
  for (final p in raw['employees']) {
    await db.into(db.employeeRows).insert(EmployeeRow.fromJson(p));
  }
  for (final r in raw['rates']) {
    await db.into(db.employeeRateRows).insert(EmployeeRateRow.fromJson(r));
  }
  for (final w in raw['shifts']) {
    await db.into(db.teamShiftRows).insert(TeamShiftRow.fromJson(w));
  }
  for (final b in raw['breaks']) {
    await db.into(db.teamBreakRows).insert(TeamBreakRow.fromJson(b));
  }
  for (final c in raw['changes']) {
    await db.into(db.shiftChangeRows).insert(ShiftChangeRow.fromJson(c));
  }
});

Future<void> backupDialog(BuildContext context, AppDatabase db, AppStrings s, bool save) async {
  final title = save
      ? s.tr('Team sichern', 'Back up team', 'Backup del team')
      : s.tr(
          'Leeren Betrieb aus Sicherung einrichten',
          'Restore into empty business',
          'Ripristina in azienda vuota',
        );
  final password = await showDialog<String>(
    context: context,
    builder: (_) => _Password(s, title, save),
  );
  if (password == null || !context.mounted) return;
  final messenger = ScaffoldMessenger.of(context);
  messenger.showSnackBar(SnackBar(content: Text('$title …')));
  try {
    if (save) {
      final bytes = await teamSnapshot(db);
      final encrypted = await Isolate.run(() => protectTeam(bytes, password, true));
      if (await FilePicker.saveFile(
            fileName: 'StempelTakt_${DateTime.now().millisecondsSinceEpoch}.stt',
            bytes: encrypted,
          ) ==
          null) {
        return;
      }
    } else {
      final file = await FilePicker.pickFile();
      if (file == null) return;
      final bytes = await file.readAsBytes();
      final decrypted = await Isolate.run(() => protectTeam(bytes, password, false));
      await restoreTeam(db, decrypted);
    }
    messenger.showSnackBar(SnackBar(content: Text('$title ✓')));
  } catch (_) {
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          s.tr(
            'Sicherung fehlgeschlagen. Prüfe Datei und Passwort.',
            'Backup failed. Check file and password.',
            'Operazione fallita. Controlla file e password.',
          ),
        ),
      ),
    );
  }
}

class _Password extends StatefulWidget {
  const _Password(this.s, this.title, this.save);
  final AppStrings s;
  final String title;
  final bool save;
  @override
  State<_Password> createState() => _PasswordState();
}

class _PasswordState extends State<_Password> {
  static const minimumLength = 4;
  String password = '', repeat = '';
  bool showPassword = false, showRepeat = false;

  Widget passwordField({required bool confirm}) {
    final s = widget.s;
    final visible = confirm ? showRepeat : showPassword;
    final mismatch = confirm && repeat.isNotEmpty && password != repeat;
    return TextField(
      obscureText: !visible,
      enableSuggestions: false,
      autocorrect: false,
      textInputAction: widget.save && !confirm ? TextInputAction.next : TextInputAction.done,
      decoration: InputDecoration(
        labelText: confirm
            ? s.tr('Passwort bestätigen', 'Confirm password', 'Conferma password')
            : s.tr('Passwort', 'Password', 'Password'),
        errorMaxLines: 3,
        errorText: mismatch
            ? s.tr(
                'Die Passwörter stimmen nicht überein.',
                'Passwords do not match.',
                'Le password non coincidono.',
              )
            : null,
        suffixIcon: IconButton(
          tooltip: visible
              ? s.tr('Passwort verbergen', 'Hide password', 'Nascondi password')
              : s.tr('Passwort anzeigen', 'Show password', 'Mostra password'),
          icon: Icon(visible ? Icons.visibility_off_outlined : Icons.visibility_outlined),
          onPressed: () => setState(() {
            if (confirm) {
              showRepeat = !showRepeat;
            } else {
              showPassword = !showPassword;
            }
          }),
        ),
      ),
      onChanged: (value) => setState(() {
        if (confirm) {
          repeat = value;
        } else {
          password = value;
        }
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.s;
    // Beim Laden zählt das ursprüngliche Passwort unverändert. Die Regeln
    // für neu gewählte Passwörter dürfen alte Sicherungen nicht aussperren.
    final valid = widget.save
        ? password.trim().characters.length >= minimumLength && password == repeat
        : password.isNotEmpty;
    return AlertDialog(
      scrollable: true,
      title: Text(widget.title),
      content: Column(
        spacing: 20,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.save
                ? s.tr(
                    'Wähle mindestens $minimumLength Zeichen. Ein längeres Passwort schützt deine Teamdaten besser. Speichere die Datei lokal.',
                    'Use at least $minimumLength characters. A longer password protects your team data better. Save the file locally.',
                    'Usa almeno $minimumLength caratteri. Una password più lunga protegge meglio i dati del team. Salva il file in locale.',
                  )
                : s.tr(
                    'Gib das Passwort deiner lokalen Sicherung ein.',
                    'Enter the password for your local backup.',
                    'Inserisci la password del backup locale.',
                  ),
          ),
          passwordField(confirm: false),
          if (widget.save) passwordField(confirm: true),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(s.cancel)),
        FilledButton(
          onPressed: valid ? () => Navigator.pop(context, password) : null,
          child: const Text('OK'),
        ),
      ],
    );
  }
}
