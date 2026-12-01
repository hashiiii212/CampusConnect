import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Design tokens taken from the CampusConnect HTML prototype.
class AppColors {
  AppColors._();

  static const navy = Color(0xFF172B4D);
  static const blue = Color(0xFF3978D4);
  static const pale = Color(0xFFF3F6FA);
  static const white = Color(0xFFFFFFFF);
  static const muted = Color(0xFF718096);
  static const line = Color(0xFFE4EAF2);
  static const success = Color(0xFF21865B);
  static const danger = Color(0xFFC94B4B);
  static const dangerLine = Color(0xFFF0DADA);

  static const iconTile = Color(0xFFEAF1FC);
  static const quickTile = Color(0xFFF1F5FC);
  static const quickTileLine = Color(0xFFE3EBF8);
  static const inputLine = Color(0xFFDCE4EF);
  static const label = Color(0xFF53647D);
  static const navInactive = Color(0xFF8391A5);
  static const divider = Color(0xFFEEF1F5);
  static const tagBg = Color(0xFFFFF0E9);
  static const tagText = Color(0xFFC65A35);
}

class AppTheme {
  AppTheme._();

  static const double radius = 16;

  static ThemeData light() {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.navy,
        primary: AppColors.navy,
        secondary: AppColors.blue,
        surface: AppColors.white,
      ),
      scaffoldBackgroundColor: AppColors.white,
    );

    return base.copyWith(
      textTheme: GoogleFonts.interTextTheme(base.textTheme).apply(
        bodyColor: AppColors.navy,
        displayColor: AppColors.navy,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.navy,
        contentTextStyle: GoogleFonts.inter(
          color: Colors.white,
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

/// Reusable text styles matching the prototype's h2 / h3 / small / muted.
class AppText {
  AppText._();

  static TextStyle h2({double size = 23}) => GoogleFonts.inter(
        fontSize: size,
        height: 1.2,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.7,
        color: AppColors.navy,
      );

  static TextStyle h3({double size = 16}) => GoogleFonts.inter(
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.25,
        color: AppColors.navy,
      );

  static TextStyle small({Color color = AppColors.muted, double size = 12}) =>
      GoogleFonts.inter(fontSize: size, color: color);
}
