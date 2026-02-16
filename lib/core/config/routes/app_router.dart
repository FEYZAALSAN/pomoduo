import 'package:flutter/material.dart';
import '../../../features/home/presentation/pages/home_page.dart';
import '../../../features/settings/presentation/pages/settings_page.dart';
import '../../../features/statistics/presentation/pages/statistics_page.dart';

class AppRouter {
  static const String home = '/';
  static const String settings = '/settings';
  static const String statistics = '/statistics';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    final routeName = settings.name ?? '';
    switch (routeName) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsPage());
      case statistics:
        return MaterialPageRoute(builder: (_) => const StatisticsPage());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Sayfa bulunamadı: $routeName'),
            ),
          ),
        );
    }
  }
}

