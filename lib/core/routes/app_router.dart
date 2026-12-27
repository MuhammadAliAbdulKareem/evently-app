import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/features/auth/presentation/screens/forget_password_screen.dart';
import 'package:evently_app/features/auth/presentation/screens/login_screen.dart';
import 'package:evently_app/features/auth/presentation/screens/register_screen.dart';
import 'package:evently_app/features/layout/screens/layout_screen.dart';
import 'package:evently_app/features/onboarding/screens/onboarding_screen.dart';
import 'package:evently_app/features/onboarding/screens/onboarding_start_screen.dart';
import 'package:flutter/material.dart';

class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.onboardingStart:
        return MaterialPageRoute(
          builder: (_) => const OnboardingStartScreen(),
          settings: settings,
        );
      case AppRoutes.onboarding:
        return MaterialPageRoute(
          builder: (_) => const OnboardingScreen(),
          settings: settings,
        );
      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
          settings: settings,
        );
      case AppRoutes.register:
        return MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
          settings: settings,
        );
      case AppRoutes.forgetPassword:
        return MaterialPageRoute(
          builder: (_) => const ForgetPasswordScreen(),
          settings: settings,
        );
      case AppRoutes.layout:
      case AppRoutes.home:
        return MaterialPageRoute(
          builder: (_) => const LayoutScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
          settings: settings,
        );
    }
  }
}
