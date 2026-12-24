<div align="center">
  <img src="assets/images/logo_full.png" alt="StempelTakt Logo" width="420"/>

  **Arbeitszeit privat und im Team erfassen – offline, auf Deutsch, Englisch und Italienisch, mit Rundung & Verdienstberechnung.**

  Flutter · Dart · Riverpod · Drift (SQLite) · Android & iOS
</div>

---

## Inhaltsverzeichnis

- [Einblick in die App](#einblick-in-die-app)
- [Erste Schritte](#erste-schritte)
- [Unternehmermodus](#unternehmermodus)
  - [Team und Schichten](#team-und-schichten)
  - [Teamkalender und Berichte](#teamkalender-und-berichte)
  - [Lokale Sicherung und Zugriff](#lokale-sicherung-und-zugriff)
- [Stempeln und Schichten bearbeiten](#stempeln-und-schichten-bearbeiten)
- [Kalender](#kalender)
- [Überstunden und Spracheingabe](#überstunden-und-spracheingabe)
- [Arbeitsprofil und Verdienst](#arbeitsprofil-und-verdienst)
- [Mehrere Unternehmen](#mehrere-unternehmen)
- [Auswertung und PDF](#auswertung-und-pdf)
- [Daten löschen](#daten-löschen)
- [Datenschutz](#datenschutz)
- [Technologien & Architektur](#technologien--architektur)
- [Projektstruktur](#projektstruktur)
- [Setup](#setup)
- [Tests](#tests)
- [Lizenz](#lizenz)

## Einblick in die App

| Stempeln | Kalender | Auswertung | Einstellungen |
| :---: | :---: | :---: | :---: |
| [![Startseite mit Stempelknopf](screenshots/stempeln.png)](screenshots/stempeln.png) | [![Kalender mit Arbeitstagen](screenshots/kalender.png)](screenshots/kalender.png) | [![Wochenbericht mit Überstunden](screenshots/auswertung.png)](screenshots/auswertung.png) | [![Arbeitsprofil und Einstellungen](screenshots/einstellungen.png)](screenshots/einstellungen.png) |

Die Vorschauen zeigen die Flutter-Ansichten mit Beispieldaten. Ein Klick öffnet das Bild in voller Größe.

## Erste Schritte

1. Wähle Deutsch, English oder Italiano und lies die AGB, die Datenschutzerklärung und die Berechtigungshinweise. Nach der Zustimmung öffnet sich die Einrichtung.
2. Wähle Privat oder Unternehmer. Im Privatmodus trage bei Bedarf deinen Namen für den Bericht, die Währung und den Stundensatz ein. Wähle deine Schichtarten und trage auf Wunsch deine Unternehmen ein. Du kannst diesen Schritt überspringen und das Profil später unter **Einstellungen → Stundensatz → Arbeitsprofil und Unternehmen bearbeiten** bearbeiten.
3. Die kurze Anleitung zeigt die wichtigsten Funktionen. In den Einstellungen kannst du sie erneut starten.

## Unternehmermodus

Unter **Einstellungen → Unternehmer** richtest du einen Betrieb auf diesem Gerät ein. Beim ersten Start ist das auch direkt nach der Zustimmung möglich. Hinterlege Betriebsname, optional deinen Namen für Berichte, Schichtarten, Währung, Lohnvorgabe und Rundung. Das Team hat eine eigene Anleitung, die du in seinen Einstellungen erneut öffnen kannst.

**Beim Update bleibt der Privatmodus aktiv.** Das private Profil, deine Arbeitgeber, vergangene Schichten und ein laufender Timer bleiben erhalten. Ein Wechsel der Ansicht beendet keine Schicht. Deine privaten Arbeitgeber sind unabhängig vom Betrieb. Es gibt keine Konten, Cloud, Gerätekopplung oder Synchronisation. Eine verantwortliche Person verwaltet das Team auf einem Gerät.

### Team und Schichten

1. Lege unter **Team → Mitarbeiter anlegen** Personen mit Namen an. Personalnummer, Rolle, Eintritt, Farbe, Notiz, Standard-Schichtart und Lohn sind optional. Verwende bei gleichen Namen unterschiedliche Personalnummern.
2. Tippe auf **Schicht starten** oder wähle mehrere Personen über die Kästchen aus. Das Uhrsymbol oben öffnet den Start mit eigener Schichtart und Notiz. Die Übersicht zeigt Beginn, Arbeitsdauer und Pausenstatus. Beim Stoppen während einer Pause endet auch die Pause. Nach einem Neustart berechnet die App die Timer aus den gespeicherten Zeitpunkten.
3. Über **Schicht eintragen** erfasst du vergangene Zeiten für eine oder mehrere Personen. Wähle bei Nachtarbeit auch das richtige Enddatum. Gib Pausen als Gesamtminuten oder einzelne Zeiträume ein. Eine Zeitüberschneidung bei einer Person verhindert die gesamte Gruppenbuchung. Direkt aufeinanderfolgende Schichten sind möglich.
4. Tippe auf einen Namen für das Profil oder die persönliche Auswertung. Nach dem Ausstempeln kannst du eine Person archivieren. Ihre Zeiten bleiben im Kalender und in Berichten. Im Archiv kannst du sie reaktivieren oder nach Texteingabe samt Schichten, Korrekturen und Lohnhistorie löschen.

### Teamkalender und Berichte

Der Kalender zeigt bis zu drei Farbpunkte und die Anzahl weiterer Personen. Tippe auf den Monat zur Datumsauswahl oder auf **Heute**. Die Balken des gewählten Tages verwenden dieselbe Zeitachse. Die Rahmen der Mitarbeiterkarten und der einzelnen Schichten in Kalender und Auswertung übernehmen die Profilfarbe. Tippe auf eine abgeschlossene Schicht, um sie zu bearbeiten. Für Beginn, Ende und einzelne Pausen kannst du Datum und Uhrzeit getrennt wählen.

**Schicht löschen** zeigt vor dem Löschen den Namen und Zeitraum der gespeicherten Schicht. Erst nach Bestätigung entfernt die App diese Schicht samt Pausen und Änderungshistorie. Bei einer Gruppenbuchung bleiben die Schichten der anderen Personen erhalten. Laufende Schichten musst du zuerst stoppen. Bei bestehenden Schichten zeigt **Änderungen** die früheren Fassungen.

In der **Auswertung** wählst du eine Person oder das gesamte Team und Tag, Woche, Monat, Jahr oder einen freien Zeitraum. Nur abgeschlossene Schichten zählen zum Bericht. Eine Nachtschicht gehört vollständig zum Starttag. Beginn und Ende werden mit ihrem jeweiligen UTC-Abstand gespeichert. Die Dauer ergibt sich aus der tatsächlich verstrichenen Zeit. Bei einer manuellen Eingabe gilt die Gerätezeitzone.

- **Schichten und Lohn** enthält Einzelzeiten, Schichtarten, Pausen, Rundung, Überstunden, Notizen und Verdienst.
- **Nur Zeiten** lässt Lohn und Verdienst aus. Prüfe auch die Notizen vor der Weitergabe.
- **Lohnübersicht** fasst jede Person einzeln zusammen. Die Summen bleiben nach Währung und Brutto, Netto oder ohne Angabe getrennt. Es erfolgt keine Steuerberechnung.

Der Betrieb gibt die Startwerte für neue Profile vor. Für Nachträge zählt der zum Schichtbeginn gültige Lohn. Ein leerer Betrag beim Nachtrag behält die individuellen Sätze. Ein eingetragener Betrag überschreibt sie für diese Buchung in derselben Währung. Fehlende Löhne sind gesondert ausgewiesen. Änderungen an Lohn, Währung oder Rundung verändern gespeicherte und laufende Schichten nicht. Erst werden unbezahlte Pausen abgezogen, dann wird pro Schicht gerundet. Überstunden sind in der Arbeitszeit enthalten.

[Beispiel für einen Teambericht mit zwei Währungen öffnen](screenshots/teambericht.pdf)

### Lokale Sicherung und Zugriff

Aktiviere auf Wunsch im Betriebsprofil die Gerätesperre. Die Freigabe erfolgt mit der Systemauthentifizierung des Geräts. Die Datenbank selbst ist eine lokale SQLite-Datei. Der Sperrbildschirm zeigt im Teammodus nur Anzahlen und die Dauer seit dem frühesten noch laufenden Start. Das ist keine Summe der Arbeitszeiten. Beim Wechsel in den Privatmodus erscheint wieder die private Anzeige.

Unter **Einstellungen → Verschlüsselte Teamsicherung** speicherst du eine passwortgeschützte Datei mit dem Betrieb, Personen, Lohnhistorie, Schichten, Pausen und Korrekturen. Gib ein Passwort mit mindestens vier Zeichen zweimal identisch ein. Über das Augensymbol kannst du jedes Feld einzeln ein- und ausblenden. Für Mitarbeiterdaten empfiehlt sich ein langes, einzigartiges Passwort. Wähle im Systemdialog einen lokalen Speicherort. Verwahre das Passwort getrennt. Es gibt keine Passwortwiederherstellung. **Teamsicherung laden** erscheint nur bei einem Betrieb ohne Mitarbeiter und übernimmt die gesicherte Betriebskonfiguration. Die lokale Sperreinstellung bleibt erhalten. Die Sicherung enthält keine privaten Schichten. Externe Dateien bleiben beim Löschen in der App erhalten.

Informiere Beschäftigte vor der Erfassung über die Verarbeitung ihrer Daten. Prüfe Rechtsgrundlage, Zugriffsrechte, Aufbewahrung und Löschung für deinen Betrieb. Die Berechnung dient der Kontrolle und ersetzt keine Lohnabrechnung.

## Stempeln und Schichten bearbeiten

**Pause im Privatmodus** hält den Arbeitszeitzähler an. Mit **Fortsetzen** läuft er weiter. Du kannst mehrere Pausen nehmen oder direkt aus der Pause ausstempeln. Die App speichert die gesamte Pausendauer und den Beginn einer offenen Pause lokal. Im Editor kannst du die Summe in Minuten oder als Minuten und Sekunden korrigieren. Schichtliste und PDF zeigen den Abzug.

**Beispiel** – 15:42 bis 22:12 ergeben 6 Stunden 30 Minuten. Nach einer tatsächlichen Pause von 30 Minuten bleiben 6 Stunden. Die Rundung verändert nur die Dauer nach Pausenabzug. Für abweichende Start- und Endzeiten bearbeitest du die Schicht separat.

Wähle die Schichtart und tippe auf **Schicht starten**. Sobald die App den Start bestätigt, kannst du sie schließen oder das Gerät sperren. StempelTakt speichert die Startzeit und die Konditionen lokal. Der Timer berechnet die verstrichene Zeit beim Öffnen neu. Dafür muss im Hintergrund kein Prozess weiterlaufen.

**Android** – Beim Einstempeln erscheint eine lautlose Benachrichtigung mit Schichtart, Startzeit und laufender Dauer. Erlaube ab Android 13 beim ersten Schichtstart die Benachrichtigungen. Wenn du sie ablehnst, kannst du weiter stempeln und die Berechtigung später in den Android-Einstellungen für StempelTakt aktivieren.

Android zählt die Dauer selbst weiter. Tippe auf die Benachrichtigung, um zur App zurückzukehren. Beim Ausstempeln verschwindet sie. Wenn du die Anzeige weggewischt oder das Gerät neu gestartet hast, öffne StempelTakt erneut. Der Timer verwendet die gespeicherte Startzeit.

Falls dein Sperrbildschirm nur ein Symbol zeigt, aktiviere die Detailansicht und erlaube die Anzeige von Benachrichtigungsinhalten. Beachte, dass auch selbst vergebene Schichtnamen sichtbar sind. Arbeitgeber, Notizen und Verdienst werden nicht übertragen.

**iPhone ab iOS 16.2** – Wenn Live-Aktivitäten erlaubt sind, erscheinen beim Einstempeln Schichtart, Startzeit und laufende Dauer auf dem Sperrbildschirm und auf unterstützten Geräten in der Dynamic Island. Auch selbst benannte Schichtarten sind dort sichtbar. Arbeitgeber, Notizen und Verdienst bleiben in der App.

Beim Ausstempeln entfernt StempelTakt die Anzeige. [Apple begrenzt Live-Aktivitäten auf acht Stunden](https://developer.apple.com/documentation/activitykit/displaying-live-data-with-live-activities). Bei längeren Schichten bleibt die Startzeit gespeichert. Öffne StempelTakt erneut, um die Anzeige bei Bedarf wieder zu starten.

Öffne die App am Arbeitsende und tippe auf **Schicht beenden**. Die App verwendet den Zeitpunkt des Ausstempelns. Falls du später ausstempelst, kannst du die Endzeit im Schichteditor korrigieren. Über **Bearbeiten** oder durch Antippen eines Eintrags kannst du auch Notizen und Überstunden ergänzen.

## Kalender

Die Pfeile wechseln weiterhin um einen Monat. Tippe auf den Monatsnamen und scrolle in den beiden Rädern direkt zu Monat und Jahr. Bestätige mit **OK**. Ist der ausgewählte Tag im Zielmonat nicht vorhanden, wird der letzte Tag des Monats gewählt. **Heute** bringt dich zum aktuellen Monat und öffnet den heutigen Tag.

Hellblau markiert den heutigen Tag, Dunkelblau einen Tag mit gespeicherter Schicht. Hast du heute gearbeitet, ist der Kasten zur Hälfte dunkelblau und zur Hälfte hellblau. Der Rahmen zeigt deine Auswahl.

Eine Nachtschicht von 22 bis 6 Uhr zählt zum Tag ihres Beginns. Das Entfernen oder Umbenennen einer eigenen Schichtart ändert keine früheren Einträge.

## Überstunden und Spracheingabe

Überstunden sind ein **Anteil der tatsächlichen Arbeitszeit**. Du gibst diesen Anteil selbst an. StempelTakt setzt keine feste tägliche Sollzeit voraus.

| Eingabe | Erfasste Überstunden |
| --- | --- |
| Feld leer bei einer regulären Schicht | Keine |
| `2` oder `2:00` | Zwei Stunden |
| `1:30` oder `1,5` | Eine Stunde und 30 Minuten |
| Schichtart **Überstunden** | Gesamte Schichtdauer |

Du kannst einen Befehl sprechen oder eintippen und vor dem Speichern prüfen.

- „Heute von 8 bis 18 Uhr, davon zwei Stunden Überstunden.“
- „Nachtschicht von 22 bis 6 Uhr, davon 90 Minuten Überstunden.“
- «Oggi dalle 9 alle 17, di cui due ore di straordinario.»
- “Today from 9 am to 5 pm, including two hours of overtime.”

Bei zehn Stunden Arbeitszeit und zwei Überstunden weist der Bericht acht reguläre Stunden und zwei Überstunden aus. Bei 20 € pro Stunde ergibt das 200 € ohne Zuschlag. Überstunden werden weder doppelt berechnet noch automatisch mit einem Aufschlag versehen.

## Arbeitsprofil und Verdienst

**Jede Schicht behält ihren Stundensatz, ihre Währung und die Kennzeichnung als Brutto, Netto oder ohne Angabe.** Bei laufenden Schichten gilt der Stand beim Einstempeln. Bei manuell oder per Sprache nachgetragenen Schichten gilt das Profil beim Anlegen, auch wenn das Arbeitsdatum zurückliegt.

Die App unterstützt 30 Währungen. Für 15,50 € tippst du `1550` ein. Die Anzahl der Nachkommastellen richtet sich nach der Währung. Es gibt keine Wechselkurs- oder Steuerumrechnung.

**Hinweis zum Update** – Ältere Versionen speicherten keine Konditionen pro Schicht. Die Datenbank übernimmt deshalb für diese Einträge und eine eventuell laufende Schicht einmalig die zuletzt gespeicherten Profilwerte. Frühere Änderungen lassen sich aus diesen Daten nicht rekonstruieren.

Die aktuelle Rundungsregel gilt für die abrechenbare Zeit jeder Schicht, auch bei älteren Einträgen. Du kannst minutengenau abrechnen, auf- oder abrunden oder einen Schwellenwert festlegen. Bei 30-Minuten-Blöcken und einer Schwelle von 15 Minuten werden 74 Minuten zu 60 und 75 Minuten zu 90. Die Aufteilung in reguläre Zeit und Überstunden bezieht sich auf die Arbeitszeit vor dieser Rundung.

## Mehrere Unternehmen

Wenn du mehrere Jobs hast, kannst du bei der Einrichtung oder später im Arbeitsprofil die Namen deiner Unternehmen hinterlegen. Ohne Unternehmen bleibt die Zeiterfassung wie gewohnt.

- Wähle beim Stempeln oder Nachtragen das Unternehmen. Du kannst zum Beispiel am Montag von 8 bis 12 Uhr im **Café Hafen** und von 12 bis 16 Uhr bei **Nord** arbeiten. Lege dafür zwei Schichten an.
- Per Sprache kannst du „Heute bei Café Hafen von 8 bis 12 Uhr“ sagen. Prüfe die Zuordnung vor dem Speichern. Bei mehreren erkannten Unternehmen bleibt die Auswahl offen.
- Über den Schichteditor kannst du die Zuordnung ändern. Frühere Einträge ohne Unternehmen findest du unter **Ohne Zuordnung**. Entfernst du eine Firma aus dem Profil, bleiben ihre bisherigen Schichten und die laufende Schicht erhalten.

Der Stundensatz gilt jeweils für das gesamte Arbeitsprofil. Bei unterschiedlichen Löhnen ändere ihn vor dem Einstempeln oder Nachtragen. Die Zuordnung zu einem Unternehmen wechselt den Satz nicht automatisch.

## Auswertung und PDF

Wähle einen Tag, eine Woche von Montag bis Sonntag, einen Monat, ein Jahr oder einen freien Zeitraum. Beide Grenztage zählen mit. Der PDF-Bericht enthält den optionalen Namen, den Zeitraum, Arbeitszeiten, Schichtarten, Stundensätze, Verdienste, Überstunden und Notizen.

Vor dem Teilen zeigt ein Dialog den Zeitraum, die Anzahl der Schichten und gegebenenfalls das Unternehmen an. Er verwendet die Gerätesprache (Deutsch, Englisch oder Italienisch) und sonst die App-Sprache. Der Bericht selbst folgt der App-Sprache. Die anschließende Auswahl der Ziel-App steuert Android oder iOS.

**Ein PDF je Unternehmen erstellen**

1. Wähle in der Auswertung den Zeitraum und ein Unternehmen. Prüfe den Namen am Exportknopf.
2. Speichere oder teile den Bericht. Er enthält nur Schichten, Notizen und Summen des ausgewählten Unternehmens.
3. Wechsle das Unternehmen und wiederhole den Export. Unter **Alle Unternehmen** erhältst du eine gemeinsame Übersicht mit der Zuordnung direkt unter der Schichtart.

Der Beispielbericht zeigt die Woche vom 14. bis 20. Dezember 2026 für das fiktive Café Hafen. Die vier Stunden bei Nord am Montag sind nur in der Gesamtübersicht enthalten.

[![Wochenbericht für Café Hafen mit fünf Schichten, zwei Überstunden und einer Notiz zum Ruhetag](screenshots/beispielbericht.png)](screenshots/beispielbericht.pdf)

[Beispielbericht als PDF öffnen](screenshots/beispielbericht.pdf)

Bei unterschiedlichen Stundensätzen in derselben Währung wird jede Schicht einzeln berechnet. Die App weist unterschiedliche Währungen sowie Brutto-, Netto- und unmarkierte Beträge getrennt aus. Die Berechnungen dienen der Übersicht und ersetzen keine Lohnabrechnung.

## Daten löschen

**Ein Update behält die vorhandenen Einträge.** Der Widerruf der Einwilligung entfernt ebenfalls keine Schichten.

Im Unternehmermodus entfernt **Teamdaten löschen** nur den Betrieb samt Team und laufenden Teamzeiten. Im Privatmodus kannst du bei vorhandenem Betrieb auch nur die Privatdaten samt Einwilligung zurücksetzen.

Unter **Einstellungen → Alle Daten löschen** erscheint eine Warnung. Gib je nach App-Sprache exakt `LÖSCHEN`, `DELETE` oder `ELIMINA` ein und bestätige mit der Löschtaste. Bis dahin kannst du abbrechen.

Das vollständige Löschen entfernt beide Bereiche und alle Schichten einschließlich einer laufenden Schicht, Notizen, Unternehmen, Stundensätze, Profil, Einstellungen und Einwilligungen aus der lokalen Datenbank. Die Einrichtung beginnt von vorn. Bereits außerhalb der App gespeicherte oder geteilte PDFs bleiben erhalten. Exportiere benötigte Berichte vor dem Löschen.

## Datenschutz

Die Datenschutzerklärung, Nutzungsbedingungen und Store-Hinweise sind vor der Einrichtung und in den Einstellungen beider Modi auf Deutsch, Englisch und Italienisch verfügbar. Die Bestätigung der Hinweise erteilt keine Geräteberechtigungen. Die Kontaktdaten aller Sprachfassungen stehen zentral in `legalContact` in `lib/l10n/app_strings.dart`.

Bei der betrieblichen Nutzung informiert der Betrieb die Beschäftigten gesondert über die Verarbeitung ihrer Daten. Der App-Anbieter kann lokale Einträge weder einsehen noch aus der Ferne löschen. Archivieren erhält die Daten. Nach einer Löschung können zuvor erstellte Berichte und Sicherungsdateien weiterhin Kopien enthalten.

Schichten und Einstellungen liegen in einer lokalen SQLite-Datenbank. Bei einer Deinstallation oder beim Löschen der App-Daten können sie verloren gehen. Sichere benötigte Berichte vorab. Das PDF wird lokal erzeugt. Prüfe vor dem Teilen besonders Namen und Notizen.

Die optionale Spracherkennung verwendet den Systemdienst von Android oder iOS. Je nach Geräteeinstellung kann dieser Sprachdaten an den Anbieter übermitteln. Die manuelle Eingabe funktioniert ohne Mikrofonfreigabe. Die Zustimmung lässt sich in den Einstellungen widerrufen.

## Technologien & Architektur

| Schicht | Technologie |
| --- | --- |
| UI | Flutter mit `material_ui` (Material 3) und `cupertino_ui` (Kalenderauswahl), Weiß und Dunkelblau |
| State | [Riverpod](https://riverpod.dev) (`StreamProvider`, `Notifier`) |
| Persistenz | [Drift](https://drift.simonbinder.eu) auf SQLite |
| PDF | `pdf` + `printing` |
| Sprache | `speech_to_text` |
| Tests | `flutter_test`, Drift In-Memory, `integration_test` (Android/iOS) |

**Prinzipien**

- `lib/core` und `lib/l10n` sind **reines Dart** (keine Flutter-Imports) → schnell und isoliert testbar.
- Die UI liest über Provider. Die Datenbank setzt beim Löschen alle Tabellen in einer gemeinsamen Transaktion zurück.
- Die Texte verwenden `AppStrings` und die Erweiterung `TeamStrings` mit drei erforderlichen Sprachvarianten.
- Drift-Schema 6 ergänzt den privaten Pausenstand und übernimmt die Daten älterer Versionen ohne Pausenabzug. Schema 5 ergänzt sechs Teamtabellen. Ein offenes Ende kennzeichnet laufende Schichten und Pausen. Partielle eindeutige Indizes verhindern parallele Starts derselben Person und parallele Pausen derselben Schicht.
- `TeamStore` bündelt lokale Transaktionen. Riverpod trennt die Navigation und Datenströme beider Bereiche. Eine gemeinsame Uhr aktualisiert die Live-Anzeige ohne sekündliche Schreibzugriffe.
- `local_auth` verwendet die Gerätesperre. Die manuelle Teamsicherung nutzt `file_picker` und `pointycastle` (scrypt und AES-GCM).
- Die App summiert Geldbeträge in der kleinsten Einheit der jeweiligen Währung.

```mermaid
flowchart LR
  UI[Features / Screens] --> P[Riverpod Provider]
  P --> A[Actions: Settings / Shifts]
  A --> DB[(Drift / SQLite)]
  P --> DB
  UI --> CORE[core: Rundung, Parser, Kalender, Report]
  UI --> L10N[l10n: AppStrings DE/EN/IT]
```

## Projektstruktur

```
lib/
├── main.dart · app.dart · app_theme.dart
├── core/            # reines Dart: Modelle, Rundung, Verdienst, Voice-Parser, Kalender, Report
├── l10n/            # AppStrings + StringsDe + StringsEn + StringsIt (inkl. Rechtstexte & Tour)
├── features/team/   # Team, Schichtformulare, Kalender, Berichte und Sicherung
├── data/            # Drift-Datenbank (Tabellen, Mapping)
├── state/           # Provider + Controller/Actions
└── features/        # consent · shell · punch · shifts · calendar · analytics · voice · settings · legal · tour
assets/images/       # logo_full.png · logo_mark.png · app_icon.png
assets/fonts/        # Roboto (nur PDF)
screenshots/         # Vorschauen für diese README
test/ · integration_test/
```

## Setup

Die Oberfläche verwendet die eigenständigen Flutter-Pakete `material_ui` und `cupertino_ui`. Für die aktuell aufgelösten Abhängigkeiten wurde Flutter 3.50.3 mit Dart 3.14.3 verwendet. Dazu benötigst du das Android SDK oder Xcode für iOS. Die Plattformordner sind im Projekt vorhanden. Führe die Befehle im Projektverzeichnis aus.

```bash
flutter pub get
dart run build_runner build
flutter run
```

Nach Änderungen an den Drift-Tabellen muss der generierte Datenbankcode erneut erstellt werden.

## Tests

```bash
flutter analyze
flutter test                                   # Unit-, Drift- und Widget-Tests
flutter test integration_test -d <device-id>   # Plattformtest auf Android-Emulator / iOS-Simulator
```

| Datei | Prüft |
| --- | --- |
| `test/core/time_calculator_test.dart` | Rundung, Verdienst, Zeitraum-Filter, Nachtschicht |
| `test/core/team_test.dart` und `test/widget/team_flow_test.dart` | Migration, gleichzeitige Timer, Pausen, Korrekturen, Löhne, PDF, Sicherung und Moduswechsel |
| `test/core/company_test.dart` und `test/widget/company_filter_test.dart` | Unternehmensfilter, Spracheingabe und getrennte Berichte |
| `test/core/voice_parser_test.dart` | Sprachbefehle DE/EN/IT, Datum, Zeiten, Fehlerfälle |
| `test/core/calendar_and_formatters_test.dart` | Monatsraster, Währung/Stunden DE/EN, Eingabe-Parsing |
| `test/core/localization_test.dart` | Vollständigkeit & Unterschiedlichkeit DE/EN |
| `test/core/report_builder_test.dart` und `profile_report_test.dart` | Berichte, Profile, Datenbank-Update und PDF-Erzeugung |
| `test/core/history_overtime_test.dart` | Neustart mit aktiver Schicht, frühere Stundensätze, Währungen und Überstunden |
| `test/data/app_database_test.dart` | Drift: Einstellungen, Schichten, Stempel-Transaktion |
| `test/widget/update_safety_test.dart` | Datenerhalt, Löschschutz, Rollback, Kalender, italienische Spracheingabe und PDF-Dialog |
| `test/widget/*` | Consent-Button, Sprachwechsel, Gate, Fokus-Anleitung |
| `integration_test/app_test.dart` | Kompletter Ablauf auf Android/iOS |

## Lizenz

**© 2026 Francesco Sallia. Alle Rechte vorbehalten.**

Francesco Sallia ist der alleinige Entwickler von StempelTakt. Es gilt die [proprietäre Lizenz](LICENSE). Für Bibliotheken, Schriftarten und andere Bestandteile Dritter gelten deren eigene Lizenzen. Hinweise zur im PDF verwendeten Schrift Roboto stehen in [NOTICE.txt](assets/fonts/NOTICE.txt).
