import 'package:flutter/material.dart';

/// Ortak tasarım dili. Pınar ve Şevval birlikte kullanır: değiştirmeden önce
/// haberleşin.
abstract final class AppColors {
  static const primary = Color(0xFF2E7D32);
  static const primaryLight = Color(0xFFE8F5E9);
  static const urgent = Color(0xFFC62828);
  static const urgentLight = Color(0xFFFFEBEE);
  static const photoPlaceholder = Color(0xFFD9D9D9);
  static const fieldBackground = Color(0xFFF2F2F2);
  static const border = Color(0xFFD0D0D0);
  static const textMuted = Color(0xFF757575);
}

abstract final class AppTheme {
  static final _radius = BorderRadius.circular(8);

  static final light = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      error: AppColors.urgent,
      surface: Colors.white,
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: false,
      backgroundColor: Colors.white,
      scrolledUnderElevation: 0,
      shape: Border(bottom: BorderSide(color: AppColors.border)),
    ),
    chipTheme: const ChipThemeData(
      backgroundColor: Colors.white,
      selectedColor: AppColors.primaryLight,
      side: BorderSide(color: AppColors.border),
      shape: StadiumBorder(),
    ),
    bottomSheetTheme: const BottomSheetThemeData(backgroundColor: Colors.white),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 48),
        shape: RoundedRectangleBorder(borderRadius: _radius),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, 48),
        side: const BorderSide(color: AppColors.primary),
        shape: RoundedRectangleBorder(borderRadius: _radius),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: _radius),
      hintStyle: const TextStyle(color: AppColors.textMuted),
    ),
  );
}
