import 'package:flutter/material.dart';

class AppColors {
  static const bgPrimary = Color(0xFF080D1A);
  static const bgSecondary = Color(0xFF0D1421);
  static const bgCard = Color(0xFF111827);
  static const bgCardHover = Color(0xFF151D2E);
  static const accentBlue = Color(0xFF63B3ED);
  static const accentGreen = Color(0xFF4ADE80);
  static const textPrimary = Color(0xFFFFFFFF);
  static const textSecondary = Color(0xFF8896AA);
  static const textMuted = Color(0xFF4A5568);
  static const borderColor = Color(0xFF1E2A3A);
  static const dotDay = Color(0xFFF6E05E);
  static const dotNight = Color(0xFF63B3ED);
  static const positive = Color(0xFF4ADE80);
  static const negative = Color(0xFFFC8181);
}

ThemeData get appTheme => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.bgPrimary,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.accentBlue,
    surface: AppColors.bgSecondary,
  ),
  fontFamily: 'SF Pro Display',
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.bgPrimary,
    elevation: 0,
    iconTheme: IconThemeData(color: AppColors.textPrimary),
    titleTextStyle: TextStyle(
      color: AppColors.textPrimary,
      fontSize: 16,
      fontWeight: FontWeight.w600,
      letterSpacing: 1.5,
    ),
  ),
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF090E1C),
    selectedItemColor: AppColors.accentBlue,
    unselectedItemColor: AppColors.textMuted,
    type: BottomNavigationBarType.fixed,
    elevation: 0,
  ),
);
