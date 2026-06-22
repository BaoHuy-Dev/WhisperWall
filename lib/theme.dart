import 'package:flutter/material.dart';

/// Bảng màu & gradient của WhisperWall (tông tím - màn đêm).
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF574FD6);
  static const Color primaryLight = Color(0xFF9C8FFF);
  static const Color accent = Color(0xFFFF6584);
  static const Color background = Color(0xFFF4F5FB);
  static const Color surface = Colors.white;
  static const Color textPrimary = Color(0xFF23234B);
  static const Color textSecondary = Color(0xFF6E6E8F);

  /// Mỗi người một màu avatar khác nhau.
  static const List<Color> avatarPalette = [
    Color(0xFF6C63FF),
    Color(0xFFFF6584),
    Color(0xFF2BB673),
    Color(0xFFF5A623),
    Color(0xFF36C5F0),
    Color(0xFFE5484D),
  ];

  static const LinearGradient nightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF6C63FF), Color(0xFFA06CFF)],
  );

  static Color avatarColor(int seed) =>
      avatarPalette[seed.abs() % avatarPalette.length];
}

/// Theme tổng của ứng dụng (Material 3).
ThemeData buildAppTheme() {
  final ColorScheme scheme = ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    primary: AppColors.primary,
    secondary: AppColors.accent,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      color: AppColors.surface,
      elevation: 2,
      shadowColor: AppColors.primary.withValues(alpha: 0.15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.primaryLight),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: AppColors.primaryLight.withValues(alpha: 0.5)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: AppColors.primary, width: 2),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
    ),
  );
}
