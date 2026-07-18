/// Credenciales de Supabase cargadas en tiempo de compilación.
///
/// Ejecuta la app con:
/// `flutter run --dart-define-from-file=dart_defines.json`
///
/// Copia [dart_defines.example.json] a `dart_defines.json` y completa los valores.
class SupabaseConfig {
  SupabaseConfig._();

  static const String url = String.fromEnvironment('SUPABASE_URL');

  static const String publishableKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
  );

  /// Deep link para OAuth (Google) en Android.
  static const String redirectUrl = String.fromEnvironment(
    'SUPABASE_REDIRECT_URL',
    defaultValue: 'com.example.picks_app://login-callback/',
  );

  /// Deep link para recuperación de contraseña.
  static const String resetPasswordUrl = String.fromEnvironment(
    'SUPABASE_RESET_PASSWORD_URL',
    defaultValue: 'com.example.picks_app://reset-password/',
  );

  static void validate() {
    if (url.isEmpty) {
      throw StateError(
        'SUPABASE_URL no está configurada. '
        'Usa --dart-define-from-file=dart_defines.json',
      );
    }
    if (publishableKey.isEmpty) {
      throw StateError(
        'SUPABASE_ANON_KEY no está configurada. '
        'Usa --dart-define-from-file=dart_defines.json',
      );
    }
    if (url.contains('/rest/v1')) {
      throw StateError(
        'SUPABASE_URL debe ser la URL base del proyecto '
        '(ej. https://xxx.supabase.co), sin /rest/v1',
      );
    }
  }
}
