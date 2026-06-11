import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "core/injection.dart";
import "core/theme/app_theme.dart";
import "core/theme/theme_provider.dart";
import "features/auth/presentation/pages/login_page.dart";
import "features/auth/presentation/viewmodels/personal_viewmodel.dart";
import 'package:firebase_core/firebase_core.dart';
import 'package:proyecto/features/auth/presentation/viewmodels/asistencia_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: kIsWeb
        ? const FirebaseOptions(
            apiKey: const String.fromEnvironment('FIREBASE_API_KEY'),
            authDomain: const String.fromEnvironment('FIREBASE_AUTH_DOMAIN'),
            projectId: const String.fromEnvironment('FIREBASE_PROJECT_ID'),
            storageBucket: const String.fromEnvironment('FIREBASE_STORAGE_BUCKET'),
            messagingSenderId: const String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID'),
            appId: const String.fromEnvironment('FIREBASE_APP_ID'),
          )
        : null,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AppDependencies.buildLoginViewModel(),
        ),
        ChangeNotifierProvider(create: (_) => PersonalViewModel()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AsistenciaViewModel()),
        // --- NUEVA LÍNEA PARA INSUMOS ---
        ChangeNotifierProvider(
          create: (_) => AppDependencies.buildInsumoViewModel(),
        ),
        // --- NUEVA LÍNEA PARA BODEGA ---
        ChangeNotifierProvider(
          create: (_) => AppDependencies.buildBodegaViewModel(),
        ),
        // --- NUEVA LÍNEA PARA ÓRDENES DE TRABAJO ---
        ChangeNotifierProvider(
          create: (_) => AppDependencies.buildOrdenTrabajoViewModel(),
        ),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: "Imprenta App",
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.modoActual,
            home: const LoginPage(),
          );
        },
      ),
    );
  }
}
