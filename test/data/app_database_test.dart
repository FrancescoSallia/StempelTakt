// Drift-Tests mit In-Memory-SQLite. Laufen auf dem Entwicklungsrechner (`flutter test`).
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/state/controllers.dart';

ShiftEntry _shift(
  String id,
  DateTime start, {
  ShiftCategory c = ShiftCategory.regular,
}) =>
    ShiftEntry(
      pay: const AppSettings().pay,
      id: id,
      start: start,
      end: start.add(const Duration(hours: 8)),
      category: c,
      source: ShiftSource.manual,
      createdAt: start,
      note: 'Notiz $id',
    );

void main() {
  late AppDatabase db;

  setUp(() => db = AppDatabase.inMemory());
  tearDown(() => db.close());

  test('Neue Datenbank enthält Standard-Einstellungen (Deutsch, 15 €, Schwelle 30/15)', () async {
    final s = await db.loadSettings();
    expect(s.language, AppLanguage.de);
    expect(s.hourlyRate, 15.0);
    expect(s.rounding.mode, RoundingMode.threshold);
    expect(s.rounding.intervalMinutes, 30);
    expect(s.rounding.thresholdMinutes, 15);
    expect(s.consent.isComplete, isFalse);
    expect(s.tourCompleted, isFalse);
  });

  test(
    'Einstellungen (Sprache, Satz, Rundung, Consent, Tour) bleiben gespeichert',
    () async {
      final actions = DriftSettingsActions(db);
      await actions.setLanguage(AppLanguage.en);
      await actions.setHourlyRate(18.5);
      await actions.setRounding(
        const RoundingSettings(
          mode: RoundingMode.up,
          intervalMinutes: 60,
          thresholdMinutes: 30,
        ),
      );
      await actions.acceptConsent();
      await actions.setMicrophoneEnabled(true);
      await actions.setTourCompleted(true);

      final s = await db.loadSettings();
      expect(s.language, AppLanguage.en);
      expect(s.hourlyRate, 18.5);
      expect(s.rounding.mode, RoundingMode.up);
      expect(s.rounding.intervalMinutes, 60);
      expect(s.consent.isComplete, isTrue);
      expect(s.consent.acceptedAt, isNotNull);
      expect(s.consent.microphoneEnabled, isTrue);
      expect(s.tourCompleted, isTrue);
    },
  );

  test(
    'Zustimmung widerrufen setzt Consent zurück, Schichten bleiben',
    () async {
      final actions = DriftSettingsActions(db);
      await actions.acceptConsent();
      await db.insertShift(_shift('a', DateTime(2026, 5, 1, 9)));
      await actions.revokeConsent();

      expect((await db.loadSettings()).consent.isComplete, isFalse);
      expect((await db.watchShifts().first).length, 1);
    },
  );

  test('Schichten: einfügen, absteigend sortiert, ändern, löschen', () async {
    await db.insertShift(_shift('a', DateTime(2026, 5, 1, 9)));
    await db.insertShift(
      _shift('b', DateTime(2026, 5, 3, 9), c: ShiftCategory.night),
    );

    var list = await db.watchShifts().first;
    expect(list.map((e) => e.id).toList(), ['b', 'a']);
    expect(list.first.category, ShiftCategory.night);

    await db.updateShift(list.last.copyWith(note: 'geändert'));
    list = await db.watchShifts().first;
    expect(list.last.note, 'geändert');

    await db.deleteShift('a');
    expect((await db.watchShifts().first).map((e) => e.id).toList(), ['b']);
  });

  test(
    'Stempeln: Start → laufende Sitzung → Stopp speichert Schicht atomar',
    () async {
      // Die injizierte Uhr lässt sich zwischen Ein- und Ausstempeln
      // vorstellen. So dauert die simulierte Schicht mehrere Stunden, ohne
      // den Test zu verzögern.
      var now = DateTime(2026, 5, 12, 8);
      final actions = ShiftActions(db, clock: () => now);

      await actions.startPunch(ShiftCategory.early);
      final active = await db.watchActivePunch().first;
      expect(active, isNotNull);
      expect(active!.category, ShiftCategory.early);

      now = DateTime(2026, 5, 12, 12, 12);
      final saved = await actions.stopPunch(active);
      expect(saved.end.difference(saved.start).inMinutes, 252);
      expect(await db.watchActivePunch().first, isNull);
      expect((await db.watchShifts().first).length, 1);
    },
  );

  test('Sofortiges Ein-/Ausstempeln ergibt mindestens 1 Minute', () async {
    final now = DateTime(2026, 5, 12, 8);
    final actions = ShiftActions(db, clock: () => now);
    await actions.startPunch(ShiftCategory.regular);
    final saved = await actions.stopPunch((await db.watchActivePunch().first)!);
    expect(
      saved.end.difference(saved.start),
      ShiftActions.minimumPunchDuration,
    );
  });
}
