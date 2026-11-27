import 'core/config/firebase_config.dart';
import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "core/injection.dart";
import "core/theme/app_theme.dart";
import "core/theme/theme_provider.dart";
import "features/auth/presentation/pages/login_page.dart";
import "features/auth/presentation/viewmodels/login_viewmodel.dart";
import "features/auth/presentation/viewmodels/personal_viewmodel.dart";
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import "features/auth/presentation/pages/home_page.dart";
import 'package:proyecto/features/auth/presentation/viewmodels/asistencia_viewmodel.dart';
import 'package:proyecto/features/notificaciones/presentation/viewmodels/notificacion_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: kIsWeb
        ? FirebaseConfig.webOptions
        : null,
  );
  if (kIsWeb) {
    await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
  }

  await AppDependencies.init();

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
        ChangeNotifierProvider(
          create: (_) => AppDependencies.buildThemeProvider(),
        ),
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
        // --- NUEVA LÍNEA PARA NOTIFICACIONES ---
        ChangeNotifierProvider(create: (_) => NotificacionViewModel()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: "Imprenta App",
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.modoActual,
            home: StreamBuilder<User?>(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Scaffold(
                    body: Center(child: CircularProgressIndicator()),
                  );
                }

                if (!snapshot.hasData) {
                  return const LoginPage();
                }

                return FutureBuilder(
                  future: context
                      .read<LoginViewModel>()
                      .restaurarSesionDesdeFirebase(),
                  builder: (context, sessionSnapshot) {
                    if (sessionSnapshot.connectionState !=
                        ConnectionState.done) {
                      return const Scaffold(
                        body: Center(child: CircularProgressIndicator()),
                      );
                    }

                    return const HomePage();
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
