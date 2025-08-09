import 'package:flutter/material.dart';

import 'package:mobile/src/features/counter/presentation/view/counter_screen.dart';

/// Central route management system
class AppRoutes {
  static const String counter = '/counter';
  static const String home = '/';

  /// Register all routes in one place
  static Map<String, WidgetBuilder> get routes => {
        home: (context) => const CounterScreen(),
        counter: (context) => const CounterScreen(),
      };

  /// Generate routes dynamically if needed
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case counter:
        return MaterialPageRoute<CounterScreen>(
          builder: (context) => const CounterScreen(),
          settings: settings,
        );
      case home:
      default:
        return MaterialPageRoute<CounterScreen>(
          builder: (context) => const CounterScreen(),
          settings: settings,
        );
    }
  }

  /// Navigate to specific routes with type safety
  static void navigateToCounter(BuildContext context) {
    Navigator.pushNamed(context, counter);
  }

  static void navigateToHome(BuildContext context) {
    Navigator.pushNamed(context, home);
  }
}
