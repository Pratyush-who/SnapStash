import 'package:flutter/material.dart';
import 'package:snapstash/homepage.dart';
import 'package:snapstash/screens/splash_screen.dart';
import 'package:snapstash/screens/onboarding_screen.dart';
import 'package:snapstash/theme/app_theme.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/';
  static const String homepage = '/homepage';

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(
          builder: (context) => const SplashScreen(),
          settings: settings,
        );
      case onboarding:
        return MaterialPageRoute(
          builder: (context) => const OnboardingScreen(),
          settings: settings,
        );
      case home:
      case homepage:
        return MaterialPageRoute(
          builder: (context) => const Homepage(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            appBar: AppBar(
              title: const Text('Error'),
              backgroundColor: AppColors.darkRed,
              foregroundColor: AppColors.white,
            ),
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 64,
                    color: AppColors.darkRed,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Page not found',
                    style: Theme.of(
                      context,
                    ).textTheme.headlineSmall?.copyWith(color: AppColors.black),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Route: ${settings.name}',
                    style: Theme.of(
                      context,
                    ).textTheme.bodyMedium?.copyWith(color: AppColors.black),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () =>
                        Navigator.of(context).pushReplacementNamed(home),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkRed,
                      foregroundColor: AppColors.white,
                    ),
                    child: const Text('Go Home'),
                  ),
                ],
              ),
            ),
          ),
          settings: settings,
        );
    }
  }
}
