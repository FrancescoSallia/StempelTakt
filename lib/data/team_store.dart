import 'dart:convert';

import 'package:drift/drift.dart';

import '../core/models.dart';
import '../core/time_calculator.dart';
import 'app_database.dart';

typedef Fields = Map<String, dynamic>;
Fields decodeFields(String data) => jsonDecode(data) as Fields;

enum TeamError { conflict, invalid, stale, duplicate, lock, active }

enum PunchAction { pause, resume, stop }

/// Ein Zeitintervall ist am Ende offen. So darf eine Folgeschicht genau
/// dann beginnen, wenn die vorherige endet.
typedef Rest = ({int start, int? end});

DateTime wallTime(int epoch, int offset) =>
    DateTime.fromMillisecondsSinceEpoch(epoch, isUtc: true).add(Duration(minutes: offset));

extension EmployeeInfo on EmployeeRow {
  Fields get profile => decodeFields(details);
  String get label => number == null ? name : '$name · $number';
}

class TeamWork {
  TeamWork(this.row, this.rests);
  final TeamShiftRow row;
  final List<Rest> rests;
  bool get running => row.finish == null;
  bool get paused => rests.isNotEmpty && rests.last.end == null;
  DateTime get start => wallTime(row.start, row.startOffset);
  DateTime? get end => running ? null : wallTime(row.finish!, row.endOffset!);
  late final terms = decodeFields(row.terms);
  late final currency = AppCurrency.fromCode(terms['currency']);
  late final type = RateType.values.byName(terms['type']);
  double? get rate => (terms['rate'] as num?)?.toDouble();

  int restMs(int now) =>
      row.breakMinutes * 60000 + rests.fold<int>(0, (sum, r) => sum + (r.end ?? now) - r.start);
  int elapsed(int now) => ((row.finish ?? now) - row.start - restMs(now)).clamp(0, 1 << 52);

  /// Zuerst unbezahlte Pausen sekundengenau abziehen. Überstunden sind
  /// ein Anteil der Arbeitszeit und werden nicht noch einmal addiert.
  ShiftCalculation calculate(int now) => calculateShift(
    DateTime.fromMillisecondsSinceEpoch(0, isUtc: true),
    DateTime.fromMillisecondsSinceEpoch(elapsed(now), isUtc: true),
    rate ?? 0,
    RoundingSettings(
      mode: RoundingMode.values.byName(terms['mode']),
      intervalMinutes: terms['interval'],
      thresholdMinutes: terms['threshold'],
    ),
    currency: currency,
  );
}

class TeamData {
  TeamData(this.people, this.work, [this.history = const [], this.corrected = const {}]);
  final Set<int> corrected;
  final List<EmployeeRateRow> history;
  String? currencyAt(int employee, DateTime start) {
    final row = history
        .where((r) => r.employee == employee && r.since <= start.millisecondsSinceEpoch)
        .firstOrNull;
    return row == null ? null : decodeFields(row.terms)['currency'];
  }

  final List<EmployeeRow> people;
  final List<TeamWork> work;
  late final byId = {for (final p in people) p.id: p};
  late final active = {
    for (final w in work)
      if (w.running) w.row.employee: w,
  };
}

class TeamStore {
  TeamStore(this.db);
  final AppDatabase db;
  Stream<BusinessRow?> business() => db.select(db.businessRows).watchSingleOrNull();
  Future<void> configure(Fields config, {bool enabled = true}) async {
    await db
        .into(db.businessRows)
        .insertOnConflictUpdate(BusinessRow(id: 1, enabled: enabled, config: jsonEncode(config)));
  }

  /// Ein gemeinsamer Lesestand verhindert, dass die Oberfläche bei einem
  /// Gruppenstopp bereits neue Pausen mit alten Schichten kombiniert.
  Stream<TeamData> watch() => db
      .customSelect(
        'SELECT 1',
        readsFrom: {db.employeeRows, db.employeeRateRows, db.teamShiftRows, db.teamBreakRows},
      )
      .watch()
      .asyncMap((_) => load());
  Future<TeamData> load() => db.transaction(() async {
    final people = await (db.select(
      db.employeeRows,
    )..orderBy([(p) => OrderingTerm.asc(p.name)])).get();
    final rows = await (db.select(
      db.teamShiftRows,
    )..orderBy([(s) => OrderingTerm.desc(s.start)])).get();
    final rests = <int, List<Rest>>{};
    for (final b in await (db.select(
      db.teamBreakRows,
    )..orderBy([(b) => OrderingTerm.asc(b.start)])).get()) {
      (rests[b.shift] ??= []).add((start: b.start, end: b.finish));
    }
    final history = await (db.select(
      db.employeeRateRows,
    )..orderBy([(r) => OrderingTerm.desc(r.since)])).get();
    final corrected = await db.customSelect('SELECT DISTINCT shift FROM shift_change_rows').get();
    return TeamData(
      people,
      [for (final row in rows) TeamWork(row, rests[row.id] ?? [])],
      history,
      {for (final r in corrected) r.read<int>('shift')},
    );
  });

  Future<int> employee(
    String name,
    String number,
    Fields profile,
    Fields pay,
    DateTime since, {
    int? id,
  }) => db.transaction(() async {
    if (name.trim().isEmpty) throw TeamError.invalid;
    final key = number.trim().toUpperCase();
    if (key.isNotEmpty &&
        (await (db.select(
          db.employeeRows,
        )..where((p) => p.number.equals(key))).get()).any((p) => p.id != id)) {
      throw TeamError.duplicate;
    }
    final data = EmployeeRowsCompanion(
      name: Value(name.trim()),
      number: Value(key.isEmpty ? null : key),
      details: Value(jsonEncode(profile)),
    );
    final person = id ?? await db.into(db.employeeRows).insert(data);
    if (id != null &&
        await (db.update(db.employeeRows)..where((p) => p.id.equals(person))).write(data) != 1) {
      throw TeamError.stale;
    }
    // Eine reine Namens- oder Farbänderung darf einen bereits für
    // später vereinbarten Satz nicht auf heute vorziehen.
    if (id != null && (await rates(id)).firstOrNull?.terms == jsonEncode(pay)) return person;
    await db
        .into(db.employeeRateRows)
        .insertOnConflictUpdate(
          EmployeeRateRow(
            employee: person,
            since: since.millisecondsSinceEpoch,
            terms: jsonEncode(pay),
          ),
        );
    return person;
  });

  Future<List<EmployeeRateRow>> rates(int id) =>
      (db.select(db.employeeRateRows)
            ..where((r) => r.employee.equals(id))
            ..orderBy([(r) => OrderingTerm.desc(r.since)]))
          .get();

  Future<List<ShiftChangeRow>> changes(int id) =>
      (db.select(db.shiftChangeRows)
            ..where((r) => r.shift.equals(id))
            ..orderBy([(r) => OrderingTerm.desc(r.changed)]))
          .get();

  /// Der Dialog bezieht sich auf genau die angezeigte Fassung. Wenn die
  /// Schicht inzwischen geändert wurde, rollt Drift auch die Löschung der
  /// Pausen und des Änderungsverlaufs vollständig zurück.
  Future<void> deleteShift(TeamWork work) => db.transaction(() async {
    if (work.running) throw TeamError.active;
    final row = work.row;
    await _deleteDetails(row.id);
    final removed =
        await (db.delete(db.teamShiftRows)..where(
              (s) =>
                  s.id.equals(row.id) &
                  s.employee.equals(row.employee) &
                  s.revision.equals(row.revision) &
                  s.finish.isNotNull(),
            ))
            .go();
    if (removed != 1) throw TeamError.stale;
  });

  Future<void> _deleteDetails(int id) async {
    await (db.delete(db.teamBreakRows)..where((r) => r.shift.equals(id))).go();
    await (db.delete(db.shiftChangeRows)..where((r) => r.shift.equals(id))).go();
  }

  Future<void> archive(int id, bool value, {bool remove = false}) => db.transaction(() async {
    final shifts = await (db.select(db.teamShiftRows)..where((s) => s.employee.equals(id))).get();
    if (shifts.any((s) => s.finish == null)) throw TeamError.active;
    if (!remove) {
      await (db.update(
        db.employeeRows,
      )..where((p) => p.id.equals(id))).write(EmployeeRowsCompanion(archived: Value(value)));
      return;
    }
    for (final s in shifts) {
      await _deleteDetails(s.id);
    }
    await (db.delete(db.teamShiftRows)..where((r) => r.employee.equals(id))).go();
    await (db.delete(db.employeeRateRows)..where((r) => r.employee.equals(id))).go();
    await (db.delete(db.employeeRows)..where((r) => r.id.equals(id))).go();
  });

  /// Für alle ausgewählten Personen gilt dieselbe Transaktion. Bei einer
  /// Kollision werden auch bereits eingefügte Teilbuchungen zurückgenommen.
  Future<void> record(
    Set<int> ids,
    DateTime start, {
    DateTime? end,
    int minutes = 0,
    List<Rest> rests = const [],
    int overtime = 0,
    String? category,
    String note = '',
    double? rate,
    AppCurrency? rateCurrency,
    TeamWork? edit,
    int? startOffset,
    int? endOffset,
  }) => db.transaction(() async {
    final a = start.millisecondsSinceEpoch, b = end?.millisecondsSinceEpoch;
    if (a > DateTime.now().millisecondsSinceEpoch ||
        ids.isEmpty ||
        minutes < 0 ||
        overtime < 0 ||
        (minutes != 0 && rests.isNotEmpty) ||
        (edit != null &&
            (edit.running || ids.length != 1 || ids.single != edit.row.employee || b == null))) {
      throw TeamError.invalid;
    }
    if (b == null && (minutes != 0 || overtime != 0 || rests.isNotEmpty)) throw TeamError.invalid;
    var last = a, unpaid = minutes * 60000;
    for (final r in rests) {
      if (r.start < last || r.end == null || r.end! <= r.start || r.end! > b!) {
        throw TeamError.invalid;
      }
      last = r.end!;
      unpaid += last - r.start;
    }
    if (b != null &&
        (b - a <= unpaid ||
            overtime * 60000 > b - a - unpaid ||
            b > DateTime.now().millisecondsSinceEpoch)) {
      throw TeamError.invalid;
    }
    final config = decodeFields((await db.select(db.businessRows).getSingle()).config);
    for (final id in ids) {
      final person = await (db.select(
        db.employeeRows,
      )..where((p) => p.id.equals(id))).getSingleOrNull();
      if (person == null || person.archived && edit == null) throw TeamError.invalid;
      final overlaps =
          await (db.select(db.teamShiftRows)..where(
                (s) =>
                    s.employee.equals(id) &
                    (s.finish.isNull() | s.finish.isBiggerThanValue(a)) &
                    s.start.isSmallerThanValue(b ?? (1 << 60)),
              ))
              .get();
      if (overlaps.any((s) => s.id != edit?.row.id)) throw TeamError.conflict;
      // Beim Korrigieren bleiben die damals vereinbarten Konditionen erhalten.
      final historical = (await rates(id)).where((r) => r.since <= a).firstOrNull;
      final terms = edit != null
          ? {...edit.terms}
          : <String, dynamic>{
              'mode': config['mode'] ?? 'none',
              'interval': config['interval'] ?? 30,
              'threshold': config['threshold'] ?? 15,
              'currency': config['currency'] ?? 'EUR',
              'type': 'neutral',
              if (historical != null) ...decodeFields(historical.terms),
            };
      // Eine gemeinsame Eingabe darf nie stillschweigend zwischen
      // unterschiedlichen Währungen umgedeutet werden.
      if (rate != null) {
        if (rateCurrency?.code != terms['currency'] || rate < 0 || !rate.isFinite) {
          throw TeamError.invalid;
        }
        terms['rate'] = rate;
      }
      final data = TeamShiftRowsCompanion(
        employee: Value(id),
        start: Value(a),
        finish: Value(b),
        startOffset: Value(startOffset ?? start.timeZoneOffset.inMinutes),
        endOffset: Value(endOffset ?? end?.timeZoneOffset.inMinutes),
        terms: Value(jsonEncode(terms)),
        category: Value(category ?? person.profile['category'] ?? 'regular'),
        note: Value(note),
        overtime: Value(overtime),
        breakMinutes: Value(minutes),
        live: Value(edit?.row.live ?? b == null),
        revision: Value((edit?.row.revision ?? -1) + 1),
      );
      final shift = edit?.row.id ?? await db.into(db.teamShiftRows).insert(data);
      if (edit != null) {
        if (await (db.update(db.teamShiftRows)
                  ..where((s) => s.id.equals(shift) & s.revision.equals(edit.row.revision)))
                .write(data) !=
            1) {
          throw TeamError.stale;
        }
        await db
            .into(db.shiftChangeRows)
            .insert(
              ShiftChangeRowsCompanion.insert(
                shift: shift,
                changed: DateTime.now().millisecondsSinceEpoch,
                previous: jsonEncode({
                  'shift': edit.row.toJson(),
                  'breaks': [
                    for (final r in edit.rests) [r.start, r.end],
                  ],
                }),
              ),
            );
        await (db.delete(db.teamBreakRows)..where((r) => r.shift.equals(shift))).go();
      }
      for (final r in rests) {
        await db
            .into(db.teamBreakRows)
            .insert(TeamBreakRow(shift: shift, start: r.start, finish: r.end));
      }
    }
  });

  /// Die Revisionsnummer fängt Doppeltipps und veraltete Dialoge ab.
  /// Beim Ausstempeln während einer Pause endet beides exakt gleichzeitig.
  Future<void> punch(Iterable<TeamWork> selection, PunchAction action, DateTime time) =>
      db.transaction(() async {
        final now = time.millisecondsSinceEpoch;
        for (final work in selection) {
          final row = work.row;
          if (!work.running ||
              now < row.start ||
              now < (work.rests.lastOrNull?.end ?? work.rests.lastOrNull?.start ?? row.start) ||
              action == PunchAction.pause && work.paused ||
              action == PunchAction.resume && !work.paused) {
            throw TeamError.invalid;
          }
          final stop = action == PunchAction.stop;
          final count =
              await (db.update(db.teamShiftRows)..where(
                    (s) =>
                        s.id.equals(row.id) & s.finish.isNull() & s.revision.equals(row.revision),
                  ))
                  .write(
                    TeamShiftRowsCompanion(
                      revision: Value(row.revision + 1),
                      finish: stop ? Value(now) : const Value.absent(),
                      endOffset: stop ? Value(time.timeZoneOffset.inMinutes) : const Value.absent(),
                    ),
                  );
          if (count != 1) throw TeamError.stale;
          if (work.paused) {
            await (db.update(db.teamBreakRows)
                  ..where((r) => r.shift.equals(row.id) & r.finish.isNull()))
                .write(TeamBreakRowsCompanion(finish: Value(now)));
          } else if (!stop) {
            await db
                .into(db.teamBreakRows)
                .insert(TeamBreakRow(shift: row.id, start: now, finish: null));
          }
        }
      });
}
