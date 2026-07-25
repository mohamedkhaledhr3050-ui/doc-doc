import 'package:doc_doc/core/routing/routes.dart';
import 'package:doc_doc/features/auth/login/presentation/view/login_view.dart';
import 'package:doc_doc/features/onboarding/view/onboarding_view.dart';
import 'package:flutter/material.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    final arguments = settings.arguments;
    switch (settings.name) {
      case Routes.onboarding:
        return MaterialPageRoute(builder: (context) => const OnboardingView());

      case Routes.login:
        return MaterialPageRoute(builder: (context) => const LoginView());

      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(child: Text("No route defined for ${settings.name}")),
          ),
        );
    }
  }
}
