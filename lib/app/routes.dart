import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/content_detail_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/search_results_screen.dart';
import '../data/models/content_item.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String dashboard = '/dashboard';
  static const String contentDetail = '/content-detail';
  static const String favorites = '/favorites';
  static const String settings = '/settings';
  static const String searchResults = '/search-results';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case contentDetail:
        final item = settings.arguments as ContentItem;
        return MaterialPageRoute(
          builder: (_) => ContentDetailScreen(item: item),
        );
      case favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case searchResults:
        final query = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => SearchResultsScreen(query: query),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}