import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models.dart';
import '../../data/app_database.dart';
import '../../data/team_store.dart';
import '../../l10n/app_strings.dart';
import '../../state/providers.dart';

final teamStoreProvider = Provider((ref) => TeamStore(ref.watch(databaseProvider)));
final businessProvider = StreamProvider<BusinessRow?>(
  (ref) => ref.watch(teamStoreProvider).business(),
);
final teamProvider = StreamProvider.autoDispose((ref) => ref.watch(teamStoreProvider).watch());

/// Im Privatmodus werden keine Mitarbeiterprofile für die Anzeige geladen.
final displayedTeamProvider = Provider.autoDispose<TeamData?>((ref) {
  if (ref.watch(businessProvider).valueOrNull?.enabled != true) return null;
  return ref.watch(teamProvider).valueOrNull;
});
final teamClockProvider = StreamProvider.autoDispose<DateTime>((ref) async* {
  yield DateTime.now();
  yield* Stream.periodic(const Duration(seconds: 1), (_) => DateTime.now());
});

/// Nur die Navigation gehört in den Notifier. Alle Buchungen kommen nach
/// jedem Neustart direkt aus Drift, ohne zweiten veränderlichen Datenbestand.
class TeamNavigation extends AutoDisposeNotifier<int> {
  @override
  int build() => 0;
  void select(int tab) => state = tab;
}

final teamTabProvider = NotifierProvider.autoDispose<TeamNavigation, int>(TeamNavigation.new);

extension TeamStrings on AppStrings {
  String tr(String de, String en, String it) => switch (language) {
    AppLanguage.de => de,
    AppLanguage.en => en,
    AppLanguage.it => it,
  };
  String get business => tr('Unternehmer', 'Business', 'Impresa');
  String get personal => tr('Privat', 'Personal', 'Privato');
  String get staff => tr('Mitarbeiter', 'Employees', 'Dipendenti');
  String get addStaff => tr('Mitarbeiter anlegen', 'Add employee', 'Aggiungi dipendente');
  String get addWork => tr('Schicht eintragen', 'Add shift', 'Aggiungi turno');
  String get pause => tr('Pause', 'Break', 'Pausa');
  String get resume => tr('Fortsetzen', 'Resume', 'Riprendi');
  String get active => tr('Im Dienst', 'On duty', 'In servizio');
  String get inactive => tr('Frei', 'Off duty', 'Fuori servizio');
  String get archived => tr('Archiv', 'Archive', 'Archivio');
  String get all => tr('Alle', 'All', 'Tutti');
  String get businessName => tr('Betrieb', 'Business name', 'Azienda');
  String get teamIntro => tr(
    'Erfasse Zeiten für mehrere Personen auf diesem Gerät. Private Schichten bleiben getrennt. Beim Wechsel laufen alle Timer weiter.',
    'Track multiple people on this device. Personal shifts stay separate. Switching keeps all timers running.',
    'Registra più persone su questo dispositivo. I turni privati restano separati. I timer continuano anche cambiando modalità.',
  );
  String get responsibility => tr(
    'Speichere nur erforderliche Daten mit zulässiger Rechtsgrundlage. Informiere dein Team über Zweck, Zugriff und Aufbewahrung. Sichere das Gerät und prüfe Zeiten und Löhne vor der Weitergabe. Keine automatische Sicherung oder Synchronisation.',
    'Only record necessary data with a lawful basis. Inform staff about purpose, access and retention. Secure the device and check times and pay before sharing. No automatic backup or sync.',
    'Registra solo dati necessari con una base giuridica valida. Informa il personale su scopo, accesso e conservazione. Proteggi il dispositivo e verifica orari e compensi prima di condividerli. Nessun backup automatico o sincronizzazione.',
  );
  String issue(Object e) => switch (e) {
    TeamError.conflict => tr(
      'Zeitüberschneidung. Keine Schicht gespeichert.',
      'Overlap. No shifts saved.',
      'Sovrapposizione. Nessun turno salvato.',
    ),
    TeamError.duplicate => tr(
      'Personalnummer bereits vergeben.',
      'Employee ID already taken.',
      'Matricola già assegnata.',
    ),
    TeamError.active => tr('Zuerst ausstempeln.', 'Clock out first.', 'Prima termina il turno.'),
    TeamError.stale => tr(
      'Daten wurden geändert. Bitte erneut öffnen.',
      'Data changed. Reopen this form.',
      'Dati modificati. Riapri il modulo.',
    ),
    TeamError.lock => tr(
      'Gerätesperre konnte nicht bestätigt werden. Prüfe die Sicherheitseinstellungen.',
      'Could not authenticate. Check device security settings.',
      'Autenticazione non riuscita. Controlla la sicurezza del dispositivo.',
    ),
    TeamError.invalid => tr(
      'Prüfe Auswahl, Eingaben, Zeiten und Pausen. Das Ende darf nicht in der Zukunft liegen.',
      'Check selection, fields, times and breaks. End must not be in the future.',
      'Verifica selezione, campi, orari e pause. La fine non può essere futura.',
    ),
    _ => errorGeneric,
  };
}
