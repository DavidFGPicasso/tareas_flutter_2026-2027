import 'package:flutter/material.dart';
// Tema de la app.
class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5E35B1)),
    scaffoldBackgroundColor: const Color(0xFFF7F5FA),
    appBarTheme: AppBarTheme(
      backgroundColor: const Color(0xFF5E35B1),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(
        color: Color(0xFF241A31),
        fontSize: 57,
        fontWeight: FontWeight.bold,
      ),
      headlineSmall: TextStyle(
        color: Color(0xFF241A31),
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
      titleLarge: TextStyle(
        color: Color(0xFF332846),
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: TextStyle(
        color: Color(0xFF332846),
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
      bodyLarge: TextStyle(color: Color(0xFF332846), fontSize: 16, height: 1.5),
      bodyMedium: TextStyle(
        color: Color(0xFF4A4352),
        fontSize: 14,
        height: 1.5,
      ),
      bodySmall: TextStyle(color: Color(0xFF655D6D), fontSize: 12),
    ),
  );
}
