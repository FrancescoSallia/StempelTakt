import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stempeltakt/core/models.dart';
import 'package:stempeltakt/features/punch/shift_activity.dart';
import 'package:stempeltakt/state/providers.dart';

void main() {
  testWidgets('Sperrbildschirm erhält nur Start und Schicht und wird beim Stoppen geleert',
      (tester) async {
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
    final container = ProviderContainer(overrides: [
      settingsProvider.overrideWith((_) => Stream.value(settings)),
      activePunchProvider.overrideWith((_) => active.stream),
    ]);
    addTearDown(container.dispose);
    container.listen(shiftActivityProvider, (_, __) {});
    await tester.pump();
    expect(calls, isEmpty);
    final start = DateTime(2026, 12, 14, 8, 15);
    active.add(ActivePunch(
        startedAt: start,
        category: ShiftCategory.early,
        pay: settings.pay,
        company: 'Privat',
        note: 'Privat'));
    await tester.pump();
    expect(calls.last, {
      'start': start.millisecondsSinceEpoch,
      'category': 'Frühschicht',
      'since': 'Läuft seit 08:15 Uhr'
    });
    active.add(null);
    await tester.pump();
    expect(calls.last, isNull);
  });
}
