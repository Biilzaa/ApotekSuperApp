import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/router/app_router.dart';
import 'app/theme/app_theme.dart';
import 'core/constants/app_constants.dart';
import 'core/db/app_database.dart';
import 'core/db/seed_data.dart';
import 'core/providers/database_provider.dart';
import 'core/supabase/supabase_config.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseConfig.initIfConfigured();

  final db = AppDatabase();
  await SeedData.ensureInitialData(db);
  await SeedData.ensureOperationalDemoData(db);

  runApp(
    ProviderScope(
      overrides: <Override>[
        appDatabaseProvider.overrideWithValue(db),
      ],
      child: const ApotekSuperApp(),
    ),
  );
}

/// Root widget Apotek SuperApp.
///
/// Selalu berjalan dalam **Mode Terang** (`ThemeMode.light`) sesuai keputusan
/// desain UX operasional apotek/farmasi pada `DESIGN.md`.
class ApotekSuperApp extends ConsumerWidget {
  const ApotekSuperApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme(),
      themeMode: ThemeMode.light,
      routerConfig: router,
    );
  }
}
