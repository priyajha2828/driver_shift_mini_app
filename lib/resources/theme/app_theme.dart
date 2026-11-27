import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();


  static const Color primary = Color(0xFF004D6B);
  static const Color onlineGreen = Color(0xFF006D2F);
  static const Color offlineRed = Color(0xFFBA1A1A);
  static const Color background = Color(0xFFF4F9FD);
  static const Color surfaceTint = Color(0xFFE9F0F8);
  static const Color card = Colors.white;
  static const Color border = Color(0xFFDDE3EA);
  static const Color textPrimary = Color(0xFF171C20);
  static const Color textSecondary = Color(0xFF40484F);
  static const Color onlineMint = Color(0xFF7CFFA0);
  static const Color infoBanner = Color(0xFFEAF1FB);
  static const Color skipBg = Color(0xFFE6EDF5);
  static const Color skipText = Color(0xFF3A5568);
  static const Color onlineChipBg = Color(0xFFD3E4FF);
  static const Color onlineChipText = Color(0xFF004D6B);
  static const Color pausedChipBg = Color(0xFFE9EEF4);
  static const Color pausedChipText = Color(0xFF8A939B);

  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primary),
    scaffoldBackgroundColor: background,
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
      scrolledUnderElevation: 0,
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: const Color(0xFF262D35),
      contentTextStyle: const TextStyle(color: Colors.white, fontSize: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
  );
}