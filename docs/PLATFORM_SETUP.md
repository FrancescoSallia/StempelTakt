# Plattform-Setup (Android & iOS)

Das Repository enthält bewusst nur den Dart-Code, die Assets und Tests. Die nativen Ordner
`android/` und `ios/` erzeugt Flutter selbst:

```bash
flutter create --platforms=android,ios --project-name stempeltakt --org de.deinefirma .
```

`flutter create .` überschreibt keine vorhandenen Dateien (`lib/`, `pubspec.yaml`, …). Danach:

## Android – `android/app/src/main/AndroidManifest.xml`

Innerhalb von `<manifest>` (vor `<application>`):

```xml
<uses-permission android:name="android.permission.RECORD_AUDIO"/>
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.BLUETOOTH"/>
<uses-permission android:name="android.permission.BLUETOOTH_CONNECT"/>
<queries>
  <intent>
    <action android:name="android.speech.RecognitionService"/>
  </intent>
</queries>
```

`RECORD_AUDIO` wird erst zur Laufzeit angefragt, nachdem der Nutzer die Mikrofon-Freigabe in der App
bestätigt hat. Die Mindest-`minSdkVersion` bitte gegen das README von `speech_to_text` prüfen.

## iOS – `ios/Runner/Info.plist`

```xml
<key>NSMicrophoneUsageDescription</key>
<string>StempelTakt nutzt das Mikrofon nur, wenn Sie die Sprachsteuerung aktiv starten.</string>
<key>NSSpeechRecognitionUsageDescription</key>
<string>Die Spracherkennung wandelt Ihren Sprachbefehl in einen Zeiteintrag um.</string>
```

Für englische Berechtigungstexte zusätzlich `InfoPlist.strings` je Sprache in Xcode anlegen
(Project → Info → Localizations).

## App-Icon

```bash
dart run flutter_launcher_icons
```

Quelle: `assets/images/app_icon.png` (1024×1024, Symbol aus dem Logo auf Weiß).

## Drift-Code erzeugen

```bash
dart run build_runner build --delete-conflicting-outputs
```
