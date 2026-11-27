import 'package:firebase_core/firebase_core.dart';

/// Configuración pública de cliente proporcionada al compilar la aplicación.
/// Las opciones nativas de Android se cargan desde google-services.json local.
class FirebaseConfig {
  FirebaseConfig._();

  static const String _apiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const String _authDomain = String.fromEnvironment(
    'FIREBASE_AUTH_DOMAIN',
  );
  static const String _projectId = String.fromEnvironment(
    'FIREBASE_PROJECT_ID',
  );
  static const String _storageBucket = String.fromEnvironment(
    'FIREBASE_STORAGE_BUCKET',
  );
  static const String _messagingSenderId = String.fromEnvironment(
    'FIREBASE_MESSAGING_SENDER_ID',
  );
  static const String _appId = String.fromEnvironment('FIREBASE_APP_ID');

  static FirebaseOptions get webOptions {
    const fields = <String, String>{
      'FIREBASE_API_KEY': _apiKey,
      'FIREBASE_AUTH_DOMAIN': _authDomain,
      'FIREBASE_PROJECT_ID': _projectId,
      'FIREBASE_STORAGE_BUCKET': _storageBucket,
      'FIREBASE_MESSAGING_SENDER_ID': _messagingSenderId,
      'FIREBASE_APP_ID': _appId,
    };
    final missing = fields.entries
        .where((field) => field.value.trim().isEmpty)
        .map((field) => field.key)
        .join(', ');
    if (missing.isNotEmpty) {
      throw StateError(
        'Falta configurar Firebase para web: $missing. '
        'Consulta docs/FIREBASE_SETUP.md y usa '
        '--dart-define-from-file=config/firebase.local.json.',
      );
    }
    return const FirebaseOptions(
      apiKey: _apiKey,
      authDomain: _authDomain,
      projectId: _projectId,
      storageBucket: _storageBucket,
      messagingSenderId: _messagingSenderId,
      appId: _appId,
    );
  }
}
