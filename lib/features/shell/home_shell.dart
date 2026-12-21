import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models.dart';
import '../../state/providers.dart';
import '../analytics/analytics_screen.dart';
import '../calendar/calendar_screen.dart';
import '../punch/punch_screen.dart';
import '../settings/settings_screen.dart';
import '../tour/spotlight_tour.dart';

/// Hauptgerüst mit identischer Bottom-Navigation auf Android und iOS.
/// Startet außerdem die einmalige Fokus-Anleitung.
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  OverlayEntry? _tourEntry;

  @override
  void initState() {
    super.initState();
    // Einmalige Anleitung: nach dem ersten Frame starten, falls noch nicht abgeschlossen.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (!ref.read(currentSettingsProvider).tourCompleted) _startTour();
    });
  }

  @override
  void dispose() {
    _tourEntry?.remove();
    _tourEntry = null;
    super.dispose();
  }

  /// Legt die Anleitung über alle Tabs. Vor jedem Schritt wird der zugehörige
  /// Tab sichtbar, damit sich das Ziel auf dem Bildschirm vermessen lässt.
  void _startTour() {
    if (_tourEntry != null) return; // läuft bereits
    final keys = ref.read(tourKeysProvider);
    final strings = ref.read(stringsProvider);

    _tourEntry = OverlayEntry(
      builder: (_) => SpotlightTour(
        steps: TourStep.values,
        strings: strings,
        targetFor: keys.forStep,
        onStepStart: (step) => ref
            .read(selectedTabProvider.notifier)
            .select(keys.tabForStep(step)),
        onFinished: _finishTour,
      ),
    );
    Overlay.of(context, rootOverlay: true).insert(_tourEntry!);
  }

  /// Abschließen und Überspringen führen beide zum Stempelbildschirm zurück
  /// und verhindern einen automatischen Neustart der Tour.
  Future<void> _finishTour() async {
    _tourEntry?.remove();
    _tourEntry = null;
    ref.read(selectedTabProvider.notifier).select(0);
    // Als abgeschlossen markieren – wird nicht erneut automatisch gezeigt.
    await ref.read(settingsActionsProvider).setTourCompleted(true);
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(stringsProvider);
    final tab = ref.watch(selectedTabProvider);

    // „Fokus-Anleitung erneut abspielen“ aus den Einstellungen.
    ref.listen<int>(tourRequestProvider, (previous, next) {
      if (next != previous) {
        ref.read(selectedTabProvider.notifier).select(0);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _startTour();
        });
      }
    });

    return Scaffold(
      // IndexedStack hält alle Tabs im Speicher (Zustand bleibt erhalten, Tour-Ziele existieren).
      body: IndexedStack(
        index: tab,
        children: const [
          PunchScreen(),
          CalendarScreen(),
          AnalyticsScreen(),
          SettingsScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        key: const Key('bottom-nav'),
        selectedIndex: tab,
        onDestinationSelected: ref.read(selectedTabProvider.notifier).select,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.fingerprint_outlined),
            selectedIcon: const Icon(Icons.fingerprint),
            label: s.navPunch,
          ),
          NavigationDestination(
            icon: const Icon(Icons.calendar_month_outlined),
            selectedIcon: const Icon(Icons.calendar_month),
            label: s.navCalendar,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: const Icon(Icons.bar_chart),
            label: s.navAnalytics,
          ),
          NavigationDestination(
            icon: const Icon(Icons.settings_outlined),
            selectedIcon: const Icon(Icons.settings),
            label: s.navSettings,
          ),
        ],
      ),
    );
  }
}
