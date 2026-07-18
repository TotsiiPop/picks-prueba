import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../pages/auth_page.dart';
import '../pages/home_page.dart';
import '../pages/reset_password_page.dart';
import '../pages/verify_email_page.dart';
import 'auth_service.dart';

/// Enruta entre autenticación y la app según la sesión de Supabase.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  final _authService = AuthService.instance;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<AuthState>(
      stream: _authService.authStateChanges,
      builder: (context, snapshot) {
        final authState = snapshot.data;
        final session = authState?.session ?? _authService.currentSession;

        if (authState?.event == AuthChangeEvent.passwordRecovery &&
            session != null) {
          return const ResetPasswordPage();
        }

        if (session != null) {
          final user = session.user;
          if (!AuthService.isEmailVerified(user)) {
            return VerifyEmailPage(email: user.email ?? '');
          }
          return const HomePage();
        }

        return const AuthPage();
      },
    );
  }
}
