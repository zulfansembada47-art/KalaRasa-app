import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/main_shell.dart';
import 'services/api_service.dart';

void main() {
  runApp(const KalaRasaApp());
}

class KalaRasaApp extends StatelessWidget {
  const KalaRasaApp({super.key});

  @override
  Widget build(BuildContext context) {
    final api = ApiService.instance;

    return MaterialApp(
      title: 'Kala Rasa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: AnimatedBuilder(
        animation: api,
        builder: (context, _) {
          return api.isLoggedIn ? const MainShell() : const AuthScreen();
        },
      ),
    );
  }
}
