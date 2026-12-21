import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';
import 'data/app_database.dart';
import 'state/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lokale SQLite-Datenbank (Drift) – alle Daten bleiben auf dem Gerät.
  final database = AppDatabase.forProduction();

  runApp(
    ProviderScope(
      overrides: [databaseProvider.overrideWithValue(database)],
      child: const StempelTaktApp(),
    ),
  );
}
