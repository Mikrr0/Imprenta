import 'package:flutter_test/flutter_test.dart';
import 'package:proyecto/core/config/firebase_config.dart';

void main() {
  const fields = <String, String>{
    'FIREBASE_API_KEY': String.fromEnvironment('FIREBASE_API_KEY'),
    'FIREBASE_AUTH_DOMAIN': String.fromEnvironment('FIREBASE_AUTH_DOMAIN'),
    'FIREBASE_PROJECT_ID': String.fromEnvironment('FIREBASE_PROJECT_ID'),
    'FIREBASE_STORAGE_BUCKET': String.fromEnvironment(
      'FIREBASE_STORAGE_BUCKET',
    ),
    'FIREBASE_MESSAGING_SENDER_ID': String.fromEnvironment(
      'FIREBASE_MESSAGING_SENDER_ID',
    ),
    'FIREBASE_APP_ID': String.fromEnvironment('FIREBASE_APP_ID'),
  };

  test('Firebase exige una configuración web completa', () {
    if (fields.values.any((value) => value.trim().isEmpty)) {
      expect(() => FirebaseConfig.webOptions, throwsStateError);
      return;
    }
    final options = FirebaseConfig.webOptions;
    expect(options.apiKey, fields['FIREBASE_API_KEY']);
    expect(options.authDomain, fields['FIREBASE_AUTH_DOMAIN']);
    expect(options.projectId, fields['FIREBASE_PROJECT_ID']);
    expect(options.storageBucket, fields['FIREBASE_STORAGE_BUCKET']);
    expect(options.messagingSenderId, fields['FIREBASE_MESSAGING_SENDER_ID']);
    expect(options.appId, fields['FIREBASE_APP_ID']);
  });
}
