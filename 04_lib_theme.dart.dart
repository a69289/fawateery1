import 'package:flutter/material.dart';

/// Colors sampled from the design board.
class AppColors {
  static const navy = Color(0xFF0B2C63);
  static const navyDark = Color(0xFF071B44);
  static const blue = Color(0xFF1E7FE0);
  static const blueLight = Color(0xFFDCEBFF);
  static const green = Color(0xFF1DBA6A);
  static const greenDark = Color(0xFF0E8F4F);
  static const greenSoft = Color(0xFFDDF6E8);
  static const red = Color(0xFFE53A3A);
  static const redSoft = Color(0xFFFFE3E8);
  static const yellow = Color(0xFFF5B316);
  static const yellowSoft = Color(0xFFFFF3D6);
  static const bg = Color(0xFFF1F6FD);
  static const card = Color(0xFFFFFFFF);
  static const text = Color(0xFF14233F);
  static const muted = Color(0xFF7A869A);
  static const border = Color(0xFFE3EAF5);
  static const shadow = Color(0x1A1E4B8F);
}

class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.green,
      primary: AppColors.green,
      secondary: AppColors.blue,
      error: AppColors.red,
      surface: AppColors.card,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.bg,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.bg,
        foregroundColor: AppColors.text,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
            color: AppColors.text, fontSize: 20, fontWeight: FontWeight.w800),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.green,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(26)),
          textStyle: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.card,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.border)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.green, width: 1.5)),
      ),
    );
  }

  static const headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [AppColors.navyDark, AppColors.navy, AppColors.blue],
  );
  static const greenGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [AppColors.green, AppColors.greenDark],
  );
}
