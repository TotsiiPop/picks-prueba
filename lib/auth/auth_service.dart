import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_config.dart';

class AuthService {
  AuthService._();

  static final AuthService instance = AuthService._();

  SupabaseClient get _client => Supabase.instance.client;

  Stream<AuthState> get authStateChanges => _client.auth.onAuthStateChange;

  Session? get currentSession => _client.auth.currentSession;

  User? get currentUser => _client.auth.currentUser;

  static bool isEmailVerified(User user) {
    if (user.emailConfirmedAt != null) return true;

    final provider = user.appMetadata['provider'] as String?;
    if (provider == 'google') return true;

    final identities = user.identities;
    if (identities != null) {
      for (final identity in identities) {
        if (identity.provider == 'google') return true;
      }
    }

    return false;
  }

  static bool isValidEmail(String email) {
    return RegExp(r'^[\w\.\+\-]+@[\w\-]+\.[\w\.\-]+$').hasMatch(email.trim());
  }

  static String? validatePassword(String password) {
    if (password.length < 8) {
      return 'La contraseña debe tener al menos 8 caracteres.';
    }
    return null;
  }

  static String? validatePasswordConfirmation(
    String password,
    String confirmation,
  ) {
    if (password != confirmation) {
      return 'Las contraseñas no coinciden.';
    }
    return validatePassword(password);
  }

  String mapAuthError(Object error) {
    if (error is AuthException) {
      switch (error.code) {
        case 'invalid_credentials':
          return 'Correo o contraseña incorrectos.';
        case 'email_not_confirmed':
          return 'Debes verificar tu correo antes de iniciar sesión.';
        case 'user_not_found':
          return 'No existe una cuenta con ese correo.';
        case 'email_exists':
        case 'user_already_exists':
          return 'Ya existe una cuenta con ese correo.';
        case 'weak_password':
          return 'La contraseña es demasiado débil.';
        case 'over_email_send_rate_limit':
          return 'Demasiados intentos. Espera unos minutos e inténtalo de nuevo.';
        case 'validation_failed':
          return 'Revisa que el correo tenga un formato válido.';
        default:
          final message = error.message.trim();
          if (message.isNotEmpty) return message;
      }
    }

    if (error is PostgrestException) {
      return 'Error de conexión con el servidor. Inténtalo de nuevo.';
    }

    if (error is PlatformException) {
      final message = error.message?.trim();
      if (message != null && message.isNotEmpty) return message;
      return 'No se pudo completar el inicio con Google.';
    }

    final text = error.toString().toLowerCase();
    if (text.contains('socket') ||
        text.contains('network') ||
        text.contains('connection') ||
        text.contains('failed host lookup')) {
      return 'Sin conexión a internet. Revisa tu red e inténtalo de nuevo.';
    }

    if (text.contains('cancel')) {
      return 'Inicio de sesión con Google cancelado.';
    }

    return 'Ocurrió un error inesperado. Inténtalo de nuevo.';
  }

  Future<AuthResponse> signUp({
    required String email,
    required String password,
  }) async {
    return _client.auth.signUp(
      email: email.trim(),
      password: password,
      emailRedirectTo: SupabaseConfig.redirectUrl,
    );
  }

  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) {
    return _client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<bool> signInWithGoogle() async {
    try {
      final launched = await _client.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: SupabaseConfig.redirectUrl,
      );
      if (!launched) {
        throw PlatformException(
          code: 'launch_failed',
          message: 'No se pudo abrir el navegador para Google.',
        );
      }
      return true;
    } on PlatformException catch (error) {
      if (error.code == 'ACTIVITY_NOT_FOUND') {
        throw PlatformException(
          code: error.code,
          message:
              'Instala un navegador en el dispositivo e inténtalo de nuevo.',
        );
      }
      rethrow;
    }
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<void> resendVerificationEmail(String email) async {
    await _client.auth.resend(
      type: OtpType.signup,
      email: email.trim(),
      emailRedirectTo: SupabaseConfig.redirectUrl,
    );
  }

  Future<void> sendPasswordResetEmail(String email) async {
    await _client.auth.resetPasswordForEmail(
      email.trim(),
      redirectTo: SupabaseConfig.resetPasswordUrl,
    );
  }

  Future<UserResponse> updatePassword(String newPassword) async {
    return _client.auth.updateUser(UserAttributes(password: newPassword));
  }
}
