import 'package:flutter/material.dart';

import 'controllers/auth_controller.dart';
import 'models/app_user.dart';
import 'models/subject.dart';
import 'screens/dashboard_screen.dart';
import 'screens/detail_screen.dart';
import 'screens/login_screen.dart';
import 'screens/registration_screen.dart';
import 'utils/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final authController = AuthController();
  await authController.loadRememberedSession();
  runApp(MyApp(authController: authController));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.authController});

  final AuthController authController;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Multi-Screen Auth App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF276EF1)),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
        useMaterial3: true,
      ),
      home: authController.isRemembered
          ? DashboardScreen(authController: authController)
          : RegistrationScreen(authController: authController),
      routes: {
        AppRoutes.registration: (_) =>
            RegistrationScreen(authController: authController),
        AppRoutes.login: (_) => LoginScreen(authController: authController),
      },
      onGenerateRoute: (settings) {
        if (settings.name == AppRoutes.detail) {
          final subject = settings.arguments as Subject;
          return MaterialPageRoute<void>(
            builder: (_) => DetailScreen(subject: subject),
          );
        }

        if (settings.name == AppRoutes.dashboard) {
          final user = settings.arguments is AppUser
              ? settings.arguments as AppUser
              : null;
          return MaterialPageRoute<void>(
            builder: (_) => DashboardScreen(
              authController: authController,
              user: user,
            ),
          );
        }

        return null;
      },
    );
  }
}
