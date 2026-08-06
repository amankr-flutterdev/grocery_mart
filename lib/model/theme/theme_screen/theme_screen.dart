import 'package:flutter/material.dart';

class AppTheme {
  static final light = ThemeData(
    brightness: Brightness.light,

    primaryColor: const Color(0xff4F46E5),

    scaffoldBackgroundColor: Colors.white,

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xff4F46E5),
      brightness: Brightness.light,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
      elevation: 0,
      centerTitle: true,
    ),

    cardColor: Colors.white,

    iconTheme: const IconThemeData(color: Colors.black),

    dividerColor: Colors.grey,

    textTheme: const TextTheme(
      titleLarge: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: Colors.black87),
      bodyMedium: TextStyle(color: Colors.black54),
    ),
  );

  static final dark = ThemeData(
    brightness: Brightness.dark,

    primaryColor: const Color(0xff4F46E5),

    scaffoldBackgroundColor: const Color(0xff121212),

    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xff4F46E5),
      brightness: Brightness.dark,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xff1E1E1E),
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,
    ),

    cardColor: const Color(0xff1E1E1E),

    iconTheme: const IconThemeData(color: Colors.white),

    dividerColor: Colors.white24,

    textTheme: const TextTheme(
      titleLarge: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white70),
    ),
  );
}
