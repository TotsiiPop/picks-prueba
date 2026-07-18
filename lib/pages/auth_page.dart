import 'package:flutter/material.dart';

import 'forgot_password_page.dart';
import 'login_page.dart';
import 'register_page.dart';
import 'verify_email_page.dart';

/// Contenedor de navegación para las pantallas de autenticación.
class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  static const _loginRoute = '/login';
  static const _registerRoute = '/register';
  static const _forgotRoute = '/forgot';
  static const _verifyRoute = '/verify';

  static Route<void> loginRoute() {
    return MaterialPageRoute<void>(
      builder: (_) => const AuthPage(),
      settings: const RouteSettings(name: _loginRoute),
    );
  }

  static void openRegister(BuildContext context) {
    Navigator.of(context).pushNamed(_registerRoute);
  }

  static void openForgotPassword(BuildContext context) {
    Navigator.of(context).pushNamed(_forgotRoute);
  }

  static void openVerifyEmail(BuildContext context, String email) {
    Navigator.of(context).pushReplacementNamed(_verifyRoute, arguments: email);
  }

  static void backToLogin(BuildContext context) {
    Navigator.of(
      context,
    ).pushNamedAndRemoveUntil(_loginRoute, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Navigator(
      initialRoute: _loginRoute,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case _registerRoute:
            return MaterialPageRoute<void>(
              builder: (_) => const RegisterPage(),
              settings: settings,
            );
          case _forgotRoute:
            return MaterialPageRoute<void>(
              builder: (_) => const ForgotPasswordPage(),
              settings: settings,
            );
          case _verifyRoute:
            final email = settings.arguments as String? ?? '';
            return MaterialPageRoute<void>(
              builder: (_) => VerifyEmailPage(email: email),
              settings: settings,
            );
          case _loginRoute:
          default:
            return MaterialPageRoute<void>(
              builder: (_) => const LoginPage(),
              settings: const RouteSettings(name: _loginRoute),
            );
        }
      },
    );
  }
}
