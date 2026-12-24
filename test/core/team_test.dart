import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/data/team_store.dart';
import 'package:stempeltakt/features/team/team_backup.dart';
import 'package:stempeltakt/features/team/team_report.dart';
import 'package:stempeltakt/l10n/app_strings.dart';
import 'package:stempeltakt/state/controllers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final start = DateTime.utc(2024, 10, 26, 22);
  DateTime after(int minutes) => start.add(Duration(minutes: minutes));
  const config = {
    'name': 'Studio Nord',
    'owner': 'Lina Meyer',
    'mode': 'threshold',
    'threshold': 15,
    'interval': 30,
  };
  const pay = {'rate': 20.0, 'currency': 'EUR', 'type': 'gross'};
  final s = AppStrings.of(AppLanguage.de);
  late AppDatabase db;
  late TeamStore store;
  late int a, b;
  for (final version in [3, 4, 5]) {
    test(
      'Migration von v$version behält Privatdaten samt Timer, Fremdschlüssel und Neustart',
      () async {
        final dir = await Directory.systemTemp.createTemp();
        addTearDown(() => dir.delete(recursive: true));
        final file = File('${dir.path}/test.sqlite');
        final old = AppDatabase(NativeDatabase(file));
        await DriftSettingsActions(old).saveProfile(const WorkProfile(name: 'Max'), 27);
        final actions = ShiftActions(old, clock: () => start);
        await actions.addShift(
          start: after(-60),
          end: start,
          category: ShiftCategory.early,
          source: ShiftSource.manual,
          note: 'Test',
        );
        await actions.startPunch(ShiftCategory.late);
        if (version < 5) {
          for (final table in [
            'shift_change_rows',
            'team_break_rows',
            'team_shift_rows',
            'employee_rate_rows',
            'employee_rows',
            'business_rows',
          ]) {
            await old.customStatement('DROP TABLE $table');
          }
        }
        if (version == 3) {
          await old.customStatement('ALTER TABLE active_punch_rows DROP COLUMN company');
          await old.customStatement('ALTER TABLE shift_rows DROP COLUMN company');
        }
        for (final sql in [
          'ALTER TABLE shift_rows DROP COLUMN break_seconds',
          'ALTER TABLE active_punch_rows DROP COLUMN break_seconds',
          'ALTER TABLE active_punch_rows DROP COLUMN paused_at',
        ]) {
          await old.customStatement(sql);
        }
        await old.customStatement('PRAGMA user_version=$version');
        await old.close();
        final upgraded = AppDatabase(NativeDatabase(file));
        final team = TeamStore(upgraded);
        expect(await team.business().first, isNull);
        expect(
          (await upgraded.customSelect('PRAGMA foreign_key_list(team_shift_rows)').get())
              .single
              .data['table'],
          'employee_rows',
        );
        await team.configure(config);
        final id = await team.employee('Liv', '', {}, pay, start);
        await team.record({id}, start);
        await team.punch((await team.load()).work, PunchAction.pause, after(45));
        await team.configure(config, enabled: false);
        await upgraded.close();
        final reopened = AppDatabase(NativeDatabase(file));
        addTearDown(reopened.close);
        expect((await reopened.watchShifts().first).single.note, 'Test');
        expect((await reopened.watchActivePunch().first)!.pay.rate, 27);
        expect((await reopened.loadSettings()).profile.name, 'Max');
        final data = await TeamStore(reopened).load();
        expect(data.active[id]!.elapsed(after(80).millisecondsSinceEpoch), 45 * 60000);
        await reopened.eraseLocalData(includeTeam: false);
        expect((await TeamStore(reopened).load()).people, hasLength(1));
      },
    );
  }
  group('Lokaler Betrieb', () {
    setUp(() async {
      db = AppDatabase.inMemory();
      store = TeamStore(db);
      await store.configure(config);
      a = await store.employee('Mara Roth', 'A1', {}, pay, start);
      b = await store.employee('Nico Weiß', 'B2', {}, {...pay, 'currency': 'CHF'}, start);
    });
    tearDown(() async => db.close());

    test('Nur die bestätigte Schicht samt Pausen und Korrekturen entfernen', () async {
      final rest = (start: after(15).millisecondsSinceEpoch, end: after(30).millisecondsSinceEpoch);
      await store.record({a, b}, start, end: after(100), rests: [rest]);
      final original = (await store.load()).work.firstWhere((w) => w.row.employee == a);
      await store.record({a}, start, end: after(110), rests: [rest], edit: original);
      await expectLater(store.deleteShift(original), throwsA(TeamError.stale));
      final updated = (await store.load()).work.firstWhere((w) => w.row.employee == a);
      expect(updated.rests, [rest]);
      expect(await store.changes(original.row.id), hasLength(1));
      await store.deleteShift(updated);
      expect(await store.changes(original.row.id), isEmpty);
      final data = await store.load();
      expect(data.people, hasLength(2));
      expect(data.work.single.row.employee, b);
      expect(data.work.single.rests, [rest]);
      await store.record({a}, start);
      final active = (await store.load()).active[a]!;
      await expectLater(store.deleteShift(active), throwsA(TeamError.active));
      expect((await store.load()).active.containsKey(a), isTrue);
    });

    test('Gruppenstart, Pause, Doppeltipp und Konflikte bleiben atomar', () async {
      await store.record({b}, start);
      await expectLater(store.record({a, b}, after(1)), throwsA(TeamError.conflict));
      expect((await store.load()).active.keys, [b]);
      await store.record({a}, start);
      final live = (await store.load()).work;
      await store.punch(live, PunchAction.pause, after(50));
      await expectLater(store.punch(live, PunchAction.stop, after(55)), throwsA(TeamError.stale));
      await expectLater(store.archive(a, true), throwsA(TeamError.active));
      await store.punch((await store.load()).work, PunchAction.resume, after(70));
      await store.punch((await store.load()).work, PunchAction.stop, after(155));
      final data = await store.load();
      expect(data.active, isEmpty);
      expect(data.work.first.calculate(0).rawMinutes, 135);
      expect(data.work.first.calculate(0).roundedMinutes, 150);
      expect(data.work.first.calculate(0).earnings, 50);
      expect(teamTotals(s, data.work, 0), contains('CHF'));
      expect(teamTotals(s, data.work, 0), contains('EUR'));
    });

    test('Historische Sätze, Nacht, Korrektur und Pausenprüfung', () async {
      await store.employee('Mara Roth', 'A1', {}, {...pay, 'rate': 31.0}, after(180), id: a);
      await store.record(
        {a},
        start,
        end: after(180),
        startOffset: 120,
        endOffset: 60,
        overtime: 45,
        rests: [(start: after(10).millisecondsSinceEpoch, end: after(40).millisecondsSinceEpoch)],
      );
      final w = (await store.load()).work.single;
      expect(w.start.hour, 0);
      expect(w.end!.hour, 2);
      expect(w.calculate(0).rawMinutes, 150);
      expect(w.rate, 20);
      await store.record({a}, after(180), end: after(240));
      expect((await store.load()).work.first.rate, 31);
      await store.record({a}, start, end: after(180), minutes: 40, edit: w);
      expect((await db.select(db.shiftChangeRows).get()).length, 1);
      await expectLater(
        store.record({b}, start, end: after(60), minutes: 30, overtime: 31),
        throwsA(TeamError.invalid),
      );
      await expectLater(
        store.record(
          {b},
          start,
          end: after(60),
          rests: [(start: start.millisecondsSinceEpoch, end: after(75).millisecondsSinceEpoch)],
        ),
        throwsA(TeamError.invalid),
      );
      await store.archive(a, true);
      await store.archive(a, true, remove: true);
      expect((await store.load()).work, isEmpty);
      expect(await db.select(db.shiftChangeRows).get(), isEmpty);
    });

    test('Team-Backup verschlüsselt, falsches Passwort, kein Überschreiben', () async {
      await store.record({a, b}, start);
      const pw = 'Test Passwort 2026';
      final bytes = protectTeam(await teamSnapshot(db), pw, true);
      expect(() => protectTeam(bytes, 'falscher Schlüssel', false), throwsA(anything));
      final clear = protectTeam(bytes, pw, false);
      await expectLater(restoreTeam(db, clear), throwsA(TeamError.conflict));
      await db.eraseTeam();
      await store.configure(config);
      await restoreTeam(db, clear);
      expect((await store.load()).active.length, 2);
      await db.eraseLocalData();
      expect((await store.load()).people, isEmpty);
    });

    test('Team-PDF in allen Sprachen und Varianten', () async {
      await store.record(
        {a, b},
        start,
        end: after(520),
        minutes: 30,
        overtime: 60,
        note: 'Wegen Veranstaltung geöffnet',
      );
      final data = await store.load();
      for (final lang in AppLanguage.values) {
        for (final kind in TeamReportKind.values) {
          final bytes = await teamPdf(
            AppStrings.of(lang),
            config,
            data,
            data.work,
            '21.10.2024 – 27.10.2024',
            kind,
          );
          expect(bytes.length, greaterThan(1000));
          if (Platform.environment['STT_PREVIEW'] != null) {
            await File('/tmp/stt-${lang.name}-${kind.name}.pdf').writeAsBytes(bytes);
          }
        }
      }
    });

    test('Gruppenlohn bleibt auf eine Währung beschränkt', () async {
      await expectLater(
        store.record({a, b}, start, end: after(120), rate: 29, rateCurrency: AppCurrency.eur),
        throwsA(TeamError.invalid),
      );
      expect((await store.load()).work, isEmpty);
      await store.record({a}, start, end: after(120), rate: 29, rateCurrency: AppCurrency.eur);
      expect((await store.load()).work.single.calculate(0).earnings, 58);
    });
  });
}
