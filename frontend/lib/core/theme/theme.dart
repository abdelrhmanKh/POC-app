import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0E1320),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF41BFB3),
          secondary: Color(0xFF8FB9FF),
          surface: Color(0xFF1A2235),
        ),
        cardTheme: const CardThemeData(
          color: Color(0xFF1A2235),
          margin: EdgeInsets.symmetric(vertical: 8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
        ),
      );
}
