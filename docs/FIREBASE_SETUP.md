# Configurar una instancia propia de Firebase

El repositorio conserva la aplicación y sus módulos; cada desarrollador debe
proporcionar la configuración de su propio proyecto de Firebase. No hay valores
de una instancia compartida en el código versionado. No se incluyen cuentas de
servicio, claves privadas ni usuarios de prueba con contraseñas predefinidas.

## Requisitos

Instala una versión de Flutter compatible con `pubspec.yaml` y ejecuta
`flutter pub get`. Para Android instala Android SDK y el JDK requerido por Gradle.
Revisa `android/app/build.gradle.kts` para conocer el identificador de aplicación
y los requisitos de esa rama. Las ramas históricas conservan sus versiones de
dependencias y sus problemas preexistentes.

## Crear el proyecto y registrar las aplicaciones

1. En Firebase Console crea o selecciona **tu propio proyecto**.
2. Registra una aplicación web. Copia sus opciones públicas de cliente en un
   archivo local creado a partir de `config/firebase.example.json`.
3. Registra una aplicación Android con el `applicationId` que ya utiliza esta
   rama. Descarga su archivo `google-services.json` y guárdalo en
   `android/app/google-services.json`. El ejemplo con ese esquema está en
   `android/app/google-services.example.json`; sus campos vacíos no sirven
   para conectar con un proyecto.
4. Habilita Authentication con correo/contraseña y prepara Cloud Firestore en
   tu proyecto. Configura los dominios autorizados de Authentication para tu web.
5. Configura y prueba reglas de seguridad y datos iniciales propios antes de
   usar datos reales. Consulta `docs/SECURITY.md` para los límites actuales.

Android obtiene las opciones nativas desde su archivo local. Web utiliza
`String.fromEnvironment` mediante `FirebaseConfig.webOptions`. La aplicación
rechaza una configuración web incompleta con un mensaje que enumera los campos
que faltan, sin imprimir sus valores. La persistencia de sesión existente y las
aplicaciones Firebase secundarias de registro de usuarios se conservan.

## Ejecutar y compilar

Copia `config/firebase.example.json` a `config/firebase.local.json` y completa
los seis campos con la configuración de **la aplicación web** de tu proyecto.
No uses el identificador de la aplicación Android como identificador web.

```sh
flutter pub get
flutter run -d chrome --dart-define-from-file=config/firebase.local.json
flutter build web --release --dart-define-from-file=config/firebase.local.json
```

Con el `google-services.json` propio en su ubicación, ejecuta Android:

```sh
flutter run -d <ID_DEL_DISPOSITIVO_ANDROID>
flutter build apk --debug
```

Para publicar Android configura además tu propia firma de producción: la
configuración original del proyecto usa la firma de depuración. No guardes un
keystore, `key.properties` ni sus contraseñas en Git.

Las declaraciones `--dart-define` se resuelven **al compilar**, no leyendo un
`.env` durante la ejecución. Las opciones de cliente serán visibles en el
binario o JavaScript generado: no son un mecanismo para ocultar secretos.
Nunca pongas credenciales administrativas en este archivo ni en estas opciones.

Los archivos locales, las configuraciones generadas por FlutterFire, `.env`,
cuentas de servicio, archivos de firma y artefactos de compilación están
ignorados. Los ejemplos versionados contienen campos vacíos. Si prefieres
FlutterFire CLI, úsalo únicamente contra tu propio proyecto y conserva sus
archivos generados en local; este código no importa `firebase_options.dart`.

## Verificaciones locales

```sh
flutter analyze
flutter test test/firebase_config_test.dart
flutter test test/firebase_config_test.dart --dart-define-from-file=config/firebase.local.json
```

Esas pruebas verifican las opciones en memoria, sin inicializar Firebase ni
realizar peticiones. Revisa también las pruebas y advertencias propias de cada
rama. Las versiones antiguas del prototipo que comparaban una contraseña fija
ahora requieren `DEMO_LOGIN_PASSWORD` mediante una declaración de compilación.
Ese prototipo no ofrece autenticación segura ni debe desplegarse con datos reales;
las ramas actuales conservan la autenticación existente con Firebase.

## Documentación oficial

- https://firebase.google.com/docs/flutter/setup
- https://firebase.google.com/docs/projects/api-keys
- https://dart.dev/libraries/core/environment-declarations
- https://firebase.google.com/docs/rules/basics
