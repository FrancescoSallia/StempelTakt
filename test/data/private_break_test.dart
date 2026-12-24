import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/core/report_builder.dart';
import 'package:stempeltakt/core/time_calculator.dart';
import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/l10n/app_strings.dart';
import 'package:stempeltakt/state/controllers.dart';

void main() {
  final start = DateTime(2026, 1, 6, 15, 42);
  test('15:42 bis 22:12 mit Pause, Neustart, Verdienst und PDF', () async {
    final dir = await Directory.systemTemp.createTemp();
    addTearDown(() => dir.delete(recursive: true));
    final file = File('${dir.path}/test.sqlite');
    var db = AppDatabase(NativeDatabase(file));
    var now = start;
    var actions = ShiftActions(db, clock: () => now);
    Future<ActivePunch> active() async => (await db.watchActivePunch().first)!;
    await actions.startPunch(ShiftCategory.regular);
    now = start.add(const Duration(hours: 2));
    final running = await active();
    await actions.toggleBreak(running);
    await expectLater(actions.stopPunch(running), throwsStateError);
    await db.close();
    db = AppDatabase(NativeDatabase(file));
    addTearDown(db.close);
    actions = ShiftActions(db, clock: () => now);
    now = now.add(const Duration(minutes: 30));
    expect((await active()).workedAt(now), const Duration(hours: 2));
    await actions.toggleBreak(await active());
    now = DateTime(2026, 1, 6, 22, 12);
    await actions.stopPunch(await active());
    final shift = (await db.watchShifts().first).single;
    expect(shift.start, start);
    expect(shift.end, now);
    expect(shift.breakSeconds, 1800);
    final settings = await db.loadSettings();
    final calc = calculateEntry(shift, settings.rounding);
    expect(calc.rawMinutes, 360);
    expect(calc.earnings, settings.hourlyRate * 6);
    expect(shift.copyWith(category: ShiftCategory.overtime).recordedOvertime, 360);
    final report = buildReport(
      s: AppStrings.of(AppLanguage.de),
      lang: AppLanguage.de,
      periodLabel: 'Januar',
      shifts: [shift],
      settings: settings,
      generatedAt: now,
    );
    expect(report.rows.single, contains('15:42 – 22:12'));
    expect(report.rows.single.last, contains('Pause · 00:30:00'));
  });
  test('Mehrere Pausen und Ausstempeln in der Pause', () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    var now = start;
    final actions = ShiftActions(db, clock: () => now);
    await actions.startPunch(ShiftCategory.regular);
    for (final minutes in [60, 70, 130]) {
      now = start.add(Duration(minutes: minutes));
      await actions.toggleBreak((await db.watchActivePunch().first)!);
    }
    now = start.add(const Duration(minutes: 150));
    final shift = await actions.stopPunch((await db.watchActivePunch().first)!);
    expect(shift.breakSeconds, 1800);
    expect(shift.worked, const Duration(hours: 2));
    expect(await db.watchActivePunch().first, isNull);
  });
}
