import 'package:task_manager_and_expense_tracker/utils/app_imports/app_imports.dart';

class AppRoutes {
  static final GoRouter router = GoRouter(
    initialLocation: RouteNames.splash,
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
          path: RouteNames.splash,
          builder: (context, state) => const SplashScreen()),
      GoRoute(
          path: RouteNames.home,
          builder: (context, state) => const HomeScreen())
    ],
  );
}

class RouteNames {
  static const String splash = '/';
  static const String home = '/home';
}
