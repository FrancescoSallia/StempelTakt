/// Lokale Offline-Datenbank (SQLite) mit Drift.
///
/// Private Tabellen (Teamtabellen siehe team_tables.dart):
/// - [ShiftRows]       abgeschlossene Schichten
/// - [ActivePunchRows] höchstens eine laufende Stempel-Sitzung (id = 1)
/// - [SettingsRows]    genau eine Zeile (id = 1) mit allen Einstellungen
///
/// Den generierten Teil (`app_database.g.dart`) erzeugt:
/// `dart run build_runner build --delete-conflicting-outputs`
library;

import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../core/models.dart';
import 'team_tables.dart';

part 'app_database.g.dart';

class ShiftRows extends Table {
  TextColumn get id => text()();
  DateTimeColumn get startAt => dateTime()();
  DateTimeColumn get endAt => dateTime()();
  TextColumn get category => text()();
  IntColumn get breakSeconds => integer().withDefault(const Constant(0))();
  TextColumn get payJson => text().withDefault(const Constant('{}'))();
  TextColumn get company => text().withDefault(const Constant(''))();
  TextColumn get note => text().withDefault(const Constant(''))();
  IntColumn get overtimeMinutes => integer().withDefault(const Constant(0))();
  TextColumn get source => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class ActivePunchRows extends Table {
  DateTimeColumn get pausedAt => dateTime().nullable()();
  IntColumn get id => integer().withDefault(const Constant(1))();
  DateTimeColumn get startedAt => dateTime()();
  TextColumn get category => text()();
  IntColumn get breakSeconds => integer().withDefault(const Constant(0))();
  TextColumn get payJson => text().withDefault(const Constant('{}'))();
  TextColumn get company => text().withDefault(const Constant(''))();
  TextColumn get note => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}

class SettingsRows extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  // Der bestehende Spaltenname bleibt für ältere Datenbanken erhalten.
  // Die Einheit des Betrags steht im Profil, bei alten Einträgen gilt EUR.
  RealColumn get hourlyRateEur => real().withDefault(const Constant(15.0))();
  TextColumn get roundingMode => text().withDefault(const Constant('threshold'))();
  IntColumn get roundingIntervalMinutes => integer().withDefault(const Constant(30))();
  IntColumn get roundingThresholdMinutes => integer().withDefault(const Constant(15))();
  TextColumn get languageCode => text().withDefault(const Constant('de'))();
  BoolColumn get agbAccepted => boolean().withDefault(const Constant(false))();
  BoolColumn get privacyAccepted => boolean().withDefault(const Constant(false))();
  BoolColumn get permissionsAccepted => boolean().withDefault(const Constant(false))();
  BoolColumn get microphoneEnabled => boolean().withDefault(const Constant(false))();
  DateTimeColumn get consentAcceptedAt => dateTime().nullable()();
  TextColumn get profileJson => text().withDefault(const Constant('{}'))();
  BoolColumn get tourCompleted => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(
  tables: [
    ShiftRows,
    ActivePunchRows,
    SettingsRows,
    BusinessRows,
    EmployeeRows,
    EmployeeRateRows,
    TeamShiftRows,
    TeamBreakRows,
    ShiftChangeRows,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// Produktive Datenbank im App-Dokumentenordner des Geräts (Android & iOS).
  AppDatabase.forProduction() : super(driftDatabase(name: 'stempeltakt'));

  /// Flüchtige In-Memory-Datenbank für Tests.
  AppDatabase.inMemory() : super(NativeDatabase.memory());

  @override
  int get schemaVersion => 6;

  Future<void> _teamIndexes() async {
    await customStatement(
      'CREATE UNIQUE INDEX one_live_shift ON team_shift_rows(employee) WHERE finish IS NULL',
    );
    await customStatement(
      'CREATE UNIQUE INDEX one_live_break ON team_break_rows(shift) WHERE finish IS NULL',
    );
    await customStatement('CREATE INDEX shift_times ON team_shift_rows(employee, start, finish)');
  }

  /// Die Reihenfolge respektiert die Fremdschlüssel. Ein Fehler macht
  /// den gesamten Löschvorgang rückgängig.
  Future<void> eraseTeam() => transaction(() async {
    await delete(shiftChangeRows).go();
    await delete(teamBreakRows).go();
    await delete(teamShiftRows).go();
    await delete(employeeRateRows).go();
    await delete(employeeRows).go();
    await delete(businessRows).go();
  });

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
    onCreate: (m) async {
      await m.createAll();
      await _teamIndexes();
      // Die erste Zeile liefert sofort gültige Standardwerte, auch bevor
      // jemand die Einstellungen zum ersten Mal speichert.
      await into(settingsRows).insert(SettingsRowsCompanion.insert());
    },
    // Künftige Schema-Änderungen: schemaVersion erhöhen und hier migrieren.
    onUpgrade: (m, from, to) async {
      // Vorhandene Schichten und Einstellungen bleiben beim Update erhalten.
      await transaction(() async {
        // Bestehende Schichten und laufende Timer beginnen ohne Pausenabzug.
        if (from < 6) {
          await m.addColumn(shiftRows, shiftRows.breakSeconds);
          await m.addColumn(activePunchRows, activePunchRows.breakSeconds);
          await m.addColumn(activePunchRows, activePunchRows.pausedAt);
        }
        if (from < 5) {
          for (final table in <TableInfo>[
            businessRows,
            employeeRows,
            employeeRateRows,
            teamShiftRows,
            teamBreakRows,
            shiftChangeRows,
          ]) {
            await m.createTable(table);
          }
          await _teamIndexes();
        }
        if (from < 2) await m.addColumn(settingsRows, settingsRows.profileJson);
        // Bestehende Zeiten bleiben ohne Zuordnung, auch wenn später
        // das erste Unternehmen im Profil angelegt wird.
        if (from < 4) {
          await m.addColumn(shiftRows, shiftRows.company);
          await m.addColumn(activePunchRows, activePunchRows.company);
        }
        if (from < 3) {
          await m.addColumn(shiftRows, shiftRows.payJson);
          await m.addColumn(activePunchRows, activePunchRows.payJson);
          await m.addColumn(shiftRows, shiftRows.overtimeMinutes);
          // Ältere Versionen kannten nur einen globalen Stundensatz.
          // Diesen letzten bekannten Stand genau einmal übernehmen.
          final pay = _encodePay((await loadSettings()).pay);
          await update(shiftRows).write(ShiftRowsCompanion(payJson: Value(pay)));
          await update(activePunchRows).write(ActivePunchRowsCompanion(payJson: Value(pay)));
        }
      });
    },
  );

  // ── Schichten ─────────────────────────────────────────────────────────

  String _encodePay(PayTerms pay) =>
      jsonEncode({'rate': pay.rate, 'currency': pay.currency.code, 'type': pay.type.name});

  PayTerms _decodePay(String raw) {
    final data = jsonDecode(raw) as Map<String, dynamic>;
    return (
      rate: (data['rate'] as num).toDouble(),
      currency: AppCurrency.fromCode(data['currency'] as String),
      type: RateType.values.byName(data['type'] as String),
    );
  }

  /// Liefert nach jeder Änderung die Schichten mit dem neuesten Start zuerst.
  /// Die Startseite kann so direkt die jüngsten Einträge auswählen.
  Stream<List<ShiftEntry>> watchShifts() =>
      (select(shiftRows)..orderBy([(t) => OrderingTerm.desc(t.startAt)])).watch().map(
        (rows) => rows.map(_toShift).toList(),
      );

  Future<void> insertShift(ShiftEntry s) => into(shiftRows).insert(_toCompanion(s));

  Future<void> updateShift(ShiftEntry s) =>
      (update(shiftRows)..where((t) => t.id.equals(s.id))).write(_toCompanion(s));

  Future<void> deleteShift(String id) => (delete(shiftRows)..where((t) => t.id.equals(id))).go();

  // ── Laufende Stempel-Sitzung ──────────────────────────────────────────

  /// Stellt nach einem Neustart die laufende Sitzung aus der Datenbank wieder
  /// her. Eine leere Tabelle bedeutet, dass niemand eingestempelt ist.
  Stream<ActivePunch?> watchActivePunch() => select(activePunchRows).watchSingleOrNull().map(
    (row) => row == null
        ? null
        : ActivePunch(
            startedAt: row.startedAt,
            pausedAt: row.pausedAt,
            breakSeconds: row.breakSeconds,
            pay: _decodePay(row.payJson),
            category: ShiftCategory.fromStorage(row.category),
            company: row.company,
            note: row.note,
          ),
  );

  /// Die feste ID 1 reserviert genau einen Platz für die laufende Sitzung.
  /// Ein zweiter Start darf eine gespeicherte Startzeit nie überschreiben.
  Future<void> startPunch(ActivePunch p) => into(activePunchRows).insert(
    ActivePunchRowsCompanion(
      id: const Value(1),
      startedAt: Value(p.startedAt),
      pausedAt: Value(p.pausedAt),
      breakSeconds: Value(p.breakSeconds),
      payJson: Value(_encodePay(p.pay)),
      category: Value(p.category.name),
      company: Value(p.company),
      note: Value(p.note),
    ),
  );

  /// Alte Ansichten dürfen einen neueren Pausenstand weder überschreiben
  /// noch mit einem veralteten Abzug ausstempeln.
  Expression<bool> _samePunch(ActivePunch p) =>
      activePunchRows.startedAt.equals(p.startedAt) &
      activePunchRows.breakSeconds.equals(p.breakSeconds) &
      (p.pausedAt == null
          ? activePunchRows.pausedAt.isNull()
          : activePunchRows.pausedAt.equals(p.pausedAt!));

  Future<void> toggleBreak(ActivePunch p, DateTime now) async {
    if (now.isBefore(p.pausedAt ?? p.timerStart)) throw StateError('Gerätezeit prüfen');
    final count = await (update(activePunchRows)..where((_) => _samePunch(p))).write(
      ActivePunchRowsCompanion(
        pausedAt: Value(p.pausedAt == null ? now : null),
        breakSeconds: Value(p.breaksAt(now)),
      ),
    );
    if (count != 1) throw StateError('Die Stempelung hat sich geändert');
  }

  /// Speichert die fertige Schicht und beendet die laufende Sitzung atomar.
  Future<void> finishPunch(ShiftEntry shift, ActivePunch active) => transaction(() async {
    // Schlägt einer der beiden Schritte fehl, bleibt die Sitzung erhalten und
    // es entsteht keine teilweise gespeicherte Buchung.
    final removed = await (delete(activePunchRows)..where((_) => _samePunch(active))).go();
    if (removed != 1) throw StateError('Keine passende laufende Sitzung');
    await insertShift(shift);
  });

  // ── Einstellungen ─────────────────────────────────────────────────────

  /// Nur nach bestätigter Löschung aufrufen, niemals beim Start oder Update.
  /// Die Transaktion verhindert einen teilweise gelöschten Datenbestand und
  /// liefert den beobachtenden Widgets direkt den neuen Einrichtungszustand.
  Future<void> eraseLocalData({bool includeTeam = true}) => transaction(() async {
    if (includeTeam) await eraseTeam();
    await delete(activePunchRows).go();
    await delete(shiftRows).go();
    await delete(settingsRows).go();
    await into(settingsRows).insert(SettingsRowsCompanion.insert());
  });

  Stream<AppSettings> watchSettings() => select(settingsRows).watchSingleOrNull().map(_toSettings);

  Future<AppSettings> loadSettings() async =>
      _toSettings(await select(settingsRows).getSingleOrNull());

  /// Schreibt alle Einstellungen gemeinsam in dieselbe Zeile. Die Namen der
  /// Rundungsmodi bleiben unabhängig von der gewählten Anzeigesprache.
  Future<void> saveSettings(AppSettings s) => into(settingsRows).insertOnConflictUpdate(
    SettingsRowsCompanion(
      id: const Value(1),
      hourlyRateEur: Value(s.hourlyRate),
      roundingMode: Value(s.rounding.mode.name),
      roundingIntervalMinutes: Value(s.rounding.intervalMinutes),
      roundingThresholdMinutes: Value(s.rounding.thresholdMinutes),
      languageCode: Value(s.language.code),
      agbAccepted: Value(s.consent.agbAccepted),
      privacyAccepted: Value(s.consent.privacyAccepted),
      permissionsAccepted: Value(s.consent.permissionsAccepted),
      microphoneEnabled: Value(s.consent.microphoneEnabled),
      consentAcceptedAt: Value(s.consent.acceptedAt),
      tourCompleted: Value(s.tourCompleted),
      profileJson: Value(
        jsonEncode({
          'name': s.profile.name,
          'currency': s.profile.currency.code,
          'rateType': s.profile.rateType.name,
          'companies': s.profile.companies,
          'categories': s.profile.categories.map((c) => c.name).toList(),
          'setupPending': s.profile.setupPending,
        }),
      ),
    ),
  );

  // ── Mapping Zeile ⇄ Modell ────────────────────────────────────────────

  /// Liest auch Einträge mit unbekannter Herkunft oder Kategorie. Als Ersatz
  /// dienen die manuelle Erfassung und die reguläre Schicht.
  ShiftEntry _toShift(ShiftRow r) => ShiftEntry(
    id: r.id,
    pay: _decodePay(r.payJson),
    overtimeMinutes: r.overtimeMinutes,
    start: r.startAt,
    breakSeconds: r.breakSeconds,
    end: r.endAt,
    category: ShiftCategory.fromStorage(r.category),
    source: ShiftSource.values.firstWhere(
      (s) => s.name == r.source,
      orElse: () => ShiftSource.manual,
    ),
    createdAt: r.createdAt,
    company: r.company,
    note: r.note,
  );

  ShiftRowsCompanion _toCompanion(ShiftEntry s) {
    if (s.breakSeconds < 0 || s.worked.isNegative) throw ArgumentError('Unzulässige Pausendauer');
    final minutes = (s.worked.inSeconds / 60).round();
    if (s.recordedOvertime < 0 || s.recordedOvertime > minutes) {
      throw ArgumentError('Überstunden außerhalb der Schichtdauer');
    }
    return ShiftRowsCompanion(
      payJson: Value(_encodePay(s.pay)),
      breakSeconds: Value(s.breakSeconds),
      overtimeMinutes: Value(s.overtimeMinutes),
      id: Value(s.id),
      startAt: Value(s.start),
      endAt: Value(s.end),
      category: Value(s.category.name),
      company: Value(s.company),
      note: Value(s.note),
      source: Value(s.source.name),
      createdAt: Value(s.createdAt),
    );
  }

  /// Liefert bei fehlender Zeile die Standardwerte. Gespeicherte
  /// Rundungswerte werden beim Laden auf ein gültiges Intervall und eine
  /// passende Schwelle begrenzt.
  AppSettings _toSettings(SettingsRow? r) {
    if (r == null) return const AppSettings();
    return AppSettings(
      hourlyRate: r.hourlyRateEur,
      rounding: RoundingSettings(
        mode: RoundingMode.values.firstWhere(
          (m) => m.name == r.roundingMode,
          orElse: () => RoundingMode.threshold,
        ),
        intervalMinutes: r.roundingIntervalMinutes,
        thresholdMinutes: r.roundingThresholdMinutes,
      ).normalized(),
      consent: ConsentSettings(
        agbAccepted: r.agbAccepted,
        privacyAccepted: r.privacyAccepted,
        permissionsAccepted: r.permissionsAccepted,
        microphoneEnabled: r.microphoneEnabled,
        acceptedAt: r.consentAcceptedAt,
      ),
      language: AppLanguage.fromCode(r.languageCode),
      tourCompleted: r.tourCompleted,
      profile: _readProfile(r.profileJson),
    );
  }

  /// Ältere Datenbanken enthalten zunächst ein leeres Profil. Eine leere
  /// Kategorienliste würde das Einstempeln ohne Vorauswahl verhindern.
  WorkProfile _readProfile(String raw) {
    final data = jsonDecode(raw) as Map<String, dynamic>;
    final categories = (data['categories'] as List? ?? [])
        .whereType<String>()
        .map(ShiftCategory.fromStorage)
        .toSet()
        .toList();
    return WorkProfile(
      name: data['name'] as String? ?? '',
      currency: AppCurrency.fromCode(data['currency'] as String?),
      rateType: RateType.values.firstWhere(
        (type) => type.name == data['rateType'],
        orElse: () => RateType.neutral,
      ),
      companies: (data['companies'] as List? ?? []).whereType<String>().toList(),
      categories: categories.isEmpty ? ShiftCategory.values : categories,
      setupPending: data['setupPending'] == true,
    );
  }
}
