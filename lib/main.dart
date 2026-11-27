import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'screens/home_screen.dart';
import 'screens.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
      // rutas para acceder a las actividades.
      routes: {
        '/actividad1': (_) => const Actividad1(),
        '/actividad2': (_) => const Actividad2(),
        '/actividad3': (_) => const Actividad3(),
        '/actividad4': (_) => const Actividad4(),
        '/actividad5': (_) => const Actividad5(),
        '/actividad6': (_) => const Actividad6(),
        '/actividad7': (_) => const Actividad7(),
        '/actividad8': (_) => const Actividad8(),
        '/actividad9': (_) => const Actividad9(),
        '/actividad10': (_) => const Actividad10(),
        '/actividad11': (_) => const Actividad11(),
        '/actividad12': (_) => const Actividad12(),
        '/actividad13': (_) => const Actividad13(),
      },
    );
  }
}
