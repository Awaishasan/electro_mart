import 'package:flutter/material.dart';

// ─── App Color Palette ────────────────────────────────────────────────────────
class AppColors {
  AppColors._();

  /// Dark background used throughout the app
  static const Color background = Color(0xff16141f);

  /// White card / container color
  static const Color cardWhite = Color(0xffFFFFFF);

  /// Primary accent (blue)
  static const Color primary = Color(0xff00BFFF);

  /// Avatar / fab accent
  static const Color avatarBlue = Color(0xff5864fb);

  /// Positive-trend green
  static const Color trendGreen = Color(0xff0dc05a);

  /// Light text on dark backgrounds
  static const Color textLight = Color(0xfff7f8f9);

  /// Dark text on white containers
  static const Color textDark = Color(0xff1b1b27);

  /// Subtitle / muted text
  static const Color textMuted = Color(0xff9e9eb8);

  /// Bottom nav selected
  static const Color navSelected = Color(0xff00BFFF);

  /// Bottom nav unselected
  static const Color navUnselected = Color(0xff9e9eb8);
}

// ─── App Theme ────────────────────────────────────────────────────────────────
class AppTheme {
  AppTheme._();

  static ThemeData get darkTheme {
    return ThemeData(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primary,
        surface: AppColors.background,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.textLight),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.background,
        selectedItemColor: AppColors.navSelected,
        unselectedItemColor: AppColors.navUnselected,
        selectedLabelStyle: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: TextStyle(fontSize: 11),
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      fontFamily: 'Roboto',
      useMaterial3: true,
    );
  }
}
