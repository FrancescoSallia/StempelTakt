import 'features/team/team_shell.dart';
import 'features/team/team_state.dart';
import 'data/team_store.dart';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_theme.dart';
import 'core/models.dart';
import 'features/common/widgets.dart';
import 'features/consent/consent_screen.dart';
import 'features/punch/shift_activity.dart';
import 'features/shell/home_shell.dart';
import 'features/settings/profile_screen.dart';
import 'state/providers.dart';

/// Wurzel-Widget. Die gewählte App-Sprache steuert `locale`, daher stimmen
/// auch Material-Dialoge (Datums-/Zeitwähler) automatisch mit der Sprache überein.
class StempelTaktApp extends ConsumerWidget {
  const StempelTaktApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.iOS ||
            defaultTargetPlatform == TargetPlatform.android)) {
      ref.watch(shiftActivityProvider);
    }
    final business = ref.watch(businessProvider);
    final settings = ref.watch(settingsProvider);
    final language = ref.watch(currentSettingsProvider).language;

    return MaterialApp(
      title: 'StempelTakt',
      builder: (_, child) => TeamGuard(child!),
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      locale: Locale(language.code),
      supportedLocales: [for (final l in AppLanguage.values) Locale(l.code)],
      // Enthält auch die Übersetzungen für Cupertino und die Basis-Widgets.
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      // Erst die geladenen Einstellungen entscheiden über den Zugang. Die
      // vorläufigen Sprachvorgaben sagen nichts über eine frühere Zustimmung
      // aus.
      home: settings.when(
        loading: () => const SplashView(),
        error: (error, _) => ErrorView(error: error),
        // Pflicht-Zustimmung: ohne alle Häkchen gelangt niemand in die App.
        data: (s) {
          if (!s.consent.isComplete) return const ConsentScreen();
          if (business.hasError) return ErrorView(error: business.error!);
          if (!business.hasValue) return const SplashView();
          final row = business.valueOrNull;
          if (row != null && row.enabled) return TeamShell(decodeFields(row.config));
          if (s.profile.setupPending) return const ProfileScreen(setup: true);
          return const HomeShell();
        },
      ),
    );
  }
}
