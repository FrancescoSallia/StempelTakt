import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_theme.dart';
import 'core/models.dart';
import 'features/common/widgets.dart';
import 'features/consent/consent_screen.dart';
import 'features/shell/home_shell.dart';
import 'features/settings/profile_screen.dart';
import 'state/providers.dart';

/// Wurzel-Widget. Die gewählte App-Sprache steuert `locale`, daher stimmen
/// auch Material-Dialoge (Datums-/Zeitwähler) automatisch mit der Sprache überein.
class StempelTaktApp extends ConsumerWidget {
  const StempelTaktApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final language = ref.watch(currentSettingsProvider).language;

    return MaterialApp(
      title: 'StempelTakt',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      locale: Locale(language.code),
      supportedLocales: [for (final l in AppLanguage.values) Locale(l.code)],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      // Erst die geladenen Einstellungen entscheiden über den Zugang. Die
      // vorläufigen Sprachvorgaben sagen nichts über eine frühere Zustimmung
      // aus.
      home: settings.when(
        loading: () => const SplashView(),
        error: (error, _) => ErrorView(error: error),
        // Pflicht-Zustimmung: ohne alle Häkchen gelangt niemand in die App.
        data: (s) {
          if (!s.consent.isComplete) return const ConsentScreen();
          if (s.profile.setupPending) return const ProfileScreen(setup: true);
          return const HomeShell();
        },
      ),
    );
  }
}
