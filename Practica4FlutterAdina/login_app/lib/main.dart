import 'package:flutter/material.dart';
import 'package:login_app/presentation/screens.dart';
import 'package:login_app/theme/app_theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // quita la cinta "debug"
      title: 'Práctica 4 - Login',

      // Ruta con la que arranca la app: la pantalla de Login
      initialRoute: '/',

      routes: {
        '/': (context) => const LoginPage(),
        'home': (context) => const HomePage(),
      },

      onGenerateRoute: (settings) =>
          MaterialPageRoute(builder: (context) => const LoginPage()),

      theme: AppTheme(colorSeleccionado: 5).getTheme(),
    );
  }
}
