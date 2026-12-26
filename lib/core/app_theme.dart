import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF0A192F);
  static const Color accent = Color(0xFF64FFDA);
  static const Color secondary = Color(0xFFCCD6F6);
  static const Color background = Color(0xFF0A192F);
  static const Color card = Color(0xFF112240);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    primaryColor: primary,
    fontFamily: 'Cairo',
    colorScheme: const ColorScheme.dark(
      primary: accent,
      secondary: secondary,
      surface: card,
    ),
    textTheme: const TextTheme(
      displayLarge: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white),
      headlineMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
      titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: secondary),
      bodyLarge: TextStyle(fontSize: 16, height: 1.7, color: secondary),
      bodyMedium: TextStyle(fontSize: 14, height: 1.6, color: secondary),
    ),
  );
}
