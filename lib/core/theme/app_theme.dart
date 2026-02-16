import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    final colorScheme =
        ColorScheme.fromSeed(
          seedColor: const Color(0xFFFF2D95),
          brightness: Brightness.light,
        ).copyWith(
          primary: const Color(0xFFFF2D95),
          secondary: const Color(0xFF00D1FF),
          tertiary: const Color(0xFFFFC300),
          surface: const Color(0xFFFFF7FC),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: const Color(0xFFFFF2FB),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(fontWeight: FontWeight.w800),
        titleLarge: TextStyle(fontWeight: FontWeight.w700),
        bodyLarge: TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
