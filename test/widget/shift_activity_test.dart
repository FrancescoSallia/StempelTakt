import 'package:stempeltakt/data/app_database.dart';
import 'package:stempeltakt/features/team/team_state.dart';
import 'package:stempeltakt/data/team_store.dart';

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/features/punch/shift_activity.dart';
import 'package:stempeltakt/state/providers.dart';

void main() {
  testWidgets('Sperrbildschirm erhält nur Start und Schicht und wird beim Stoppen geleert', (
    tester,
  ) async {
    const channel = MethodChannel('stempeltakt/shift');
    final calls = <dynamic>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.arguments);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    const settings = AppSettings();
    final active = StreamController<ActivePunch?>();
    addTearDown(active.close);
    final container = ProviderContainer(
      overrides: [
        teamProvider.overrideWith((_) => Stream.value(TeamData([], []))),
        businessProvider.overrideWith((_) => Stream.value(null)),
        settingsProvider.overrideWith((_) => Stream.value(settings)),
        activePunchProvider.overrideWith((_) => active.stream),
      ],
    );
    addTearDown(container.dispose);
    container.listen(shiftActivityProvider, (_, __) {});
    await tester.pump(const Duration(milliseconds: 10));
    expect(calls, isEmpty);
    final start = DateTime(2026, 12, 14, 8, 15);
    active.add(
      ActivePunch(
        startedAt: start,
        category: ShiftCategory.early,
        pay: settings.pay,
        company: 'Privat',
        note: 'Privat',
      ),
    );
    await tester.pump(const Duration(milliseconds: 10));
    expect(calls.last, {
      'start': start.millisecondsSinceEpoch,
      'category': 'Frühschicht',
      'since': 'Läuft seit 08:15 Uhr',
    });
    active.add(null);
    await tester.pump(const Duration(milliseconds: 10));
    expect(calls.last, isNull);
  });

  testWidgets('Team zeigt anonymen Stand ohne private Schicht und Personendaten', (tester) async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);
    final store = TeamStore(db);
    await store.configure({'name': 'Betrieb'});
    final start = DateTime(2024, 12, 10, 8);
    final id = await store.employee('Mara', 'A1', {}, {
      'currency': 'EUR',
      'type': 'net',
      'rate': 25.0,
    }, start);
    await store.record({id}, start, note: 'Intern');
    const channel = MethodChannel('stempeltakt/shift');
    final calls = <dynamic>[];
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call.arguments);
      return null;
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
    final container = ProviderContainer(overrides: [databaseProvider.overrideWithValue(db)]);
    addTearDown(container.dispose);
    container.listen(shiftActivityProvider, (_, __) {});
    await tester.pump(const Duration(milliseconds: 10));
    await tester.pump(const Duration(milliseconds: 10));
    expect(calls.last, {
      'start': start.millisecondsSinceEpoch,
      'category': 'Team · 1 Im Dienst',
      'since': 'Pause · 0',
    });
    await store.punch(
      (await store.load()).work,
      PunchAction.pause,
      start.add(const Duration(hours: 1)),
    );
    await tester.pump(const Duration(milliseconds: 10));
    await tester.pump(const Duration(milliseconds: 10));
    expect(calls.last['since'], 'Pause · 1');
    await store.punch(
      (await store.load()).work,
      PunchAction.stop,
      start.add(const Duration(hours: 2)),
    );
    await tester.pump(const Duration(milliseconds: 10));
    await tester.pump(const Duration(milliseconds: 10));
    expect(calls.last, isNull);
  });
}
