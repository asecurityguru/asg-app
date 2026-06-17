import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const navy = Color(0xFF16233F);
  static const navyLight = Color(0xFF243759);
  static const amber = Color(0xFFF2A93B);
  static const background = Color(0xFFF4F6FA);
  static const muted = Color(0xFF6B7384);
  static const line = Color(0xFFE4E8F0);
  static const bodyText = Color(0xFF3A4254);

  static const critical = Color(0xFFE5484D);
  static const high = Color(0xFFF2A93B);
  static const medium = Color(0xFFE8C13B);
  static const low = Color(0xFF2FAE74);
}

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      primaryColor: AppColors.navy,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.navy,
        primary: AppColors.navy,
        secondary: AppColors.amber,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.navy,
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: GoogleFonts.spaceGrotesk(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      textTheme: TextTheme(
        titleLarge: GoogleFonts.spaceGrotesk(
          fontWeight: FontWeight.w700,
          color: AppColors.navy,
          fontSize: 20,
        ),
        titleMedium: GoogleFonts.spaceGrotesk(
          fontWeight: FontWeight.w600,
          color: AppColors.navy,
          fontSize: 14,
        ),
        bodyMedium: GoogleFonts.inter(color: AppColors.bodyText, fontSize: 13),
        bodySmall: GoogleFonts.inter(color: AppColors.muted, fontSize: 11.5),
      ),
    );
  }
}
