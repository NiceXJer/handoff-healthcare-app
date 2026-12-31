import 'package:flutter/material.dart';

/// Colours taken from the HTML prototype.
abstract final class AppColors {
  static const primary = Color(0xFF0F766E);
  static const surface = Color(0xFFF4F7FA);
  static const ink = Color(0xFF0F172A);
  static const border = Color(0xFFE2E8F0);
  static const amber = Color(0xFFD97706);
  static const crimson = Color(0xFFDC2626);
  static const emerald = Color(0xFF059669);
}

ThemeData buildAppTheme() {
  RoundedRectangleBorder rounded(double r, [BorderSide side = BorderSide.none]) =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(r), side: side);
  OutlineInputBorder input(Color c) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: c));

  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary).copyWith(
      primary: AppColors.primary,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      error: AppColors.crimson,
    ),
    scaffoldBackgroundColor: AppColors.surface,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.ink,
      surfaceTintColor: Colors.transparent,
      shape: Border(bottom: BorderSide(color: AppColors.border)),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: rounded(16, const BorderSide(color: AppColors.border)),
    ),
    listTileTheme: ListTileThemeData(
      tileColor: Colors.white,
      shape: rounded(16, const BorderSide(color: AppColors.border)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: input(AppColors.border),
      enabledBorder: input(AppColors.border),
      focusedBorder: input(AppColors.primary),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(48), shape: rounded(12)),
    ),
  );
}
