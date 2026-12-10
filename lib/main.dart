import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:flutter/foundation.dart';

import 'core/theme/nova_theme.dart';
import 'core/widgets/nova_shell.dart';
import 'data/nova_database.dart';
import 'data/fixture_database.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'features/vehicle/vehicle_screen.dart';
import 'features/finance/finance_screen.dart';
import 'features/shifts/shifts_screen.dart';
import 'features/more/more_screen.dart';
import 'features/calculator/calculator_screen.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/onboarding/setup_screen.dart';
import 'features/reports/reports_screen.dart';
import 'features/platforms/platforms_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es_CO');
  if (!kIsWeb) MobileAds.instance.initialize();
  if (!kIsWeb &&
      kDebugMode &&
      const bool.fromEnvironment('NOVADRIVER_VISUAL_FIXTURE')) {
    final preview = await createVisualFixtureDatabase();
    runApp(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(preview)],
        child: const NovaDriverApp(),
      ),
    );
    return;
  }
  runApp(const ProviderScope(child: NovaDriverApp()));
}

final routerProvider = Provider<GoRouter>(
  (ref) => GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(path: '/splash', builder: (_, _) => const SplashScreen()),
      GoRoute(path: '/setup', builder: (_, _) => const SetupScreen()),
      GoRoute(path: '/onboarding', builder: (_, _) => const OnboardingScreen()),
      ShellRoute(
        builder: (context, state, child) => NovaShell(child: child),
        routes: [
          GoRoute(path: '/', builder: (_, _) => const DashboardScreen()),
          GoRoute(path: '/finance', builder: (_, _) => const FinanceScreen()),
          GoRoute(path: '/shifts', builder: (_, _) => const ShiftsScreen()),
          GoRoute(path: '/vehicle', builder: (_, _) => const VehicleScreen()),
          GoRoute(path: '/more', builder: (_, _) => const MoreScreen()),
        ],
      ),
      GoRoute(path: '/calculator', builder: (_, _) => const CalculatorScreen()),
      GoRoute(path: '/reports', builder: (_, _) => const ReportsScreen()),
      GoRoute(path: '/platforms', builder: (_, _) => const PlatformsScreen()),
    ],
  ),
);

class NovaDriverApp extends ConsumerWidget {
  const NovaDriverApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(databaseProvider);
    return MaterialApp.router(
      title: 'NovaDriver',
      debugShowCheckedModeBanner: false,
      theme: NovaTheme.dark,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
