import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color primaryForestGreen = Color(0xFF2E7D32);
  static const Color primarySunsetOrange = Color(0xFFF57C00);
  static const Color secondaryEarthBrown = Color(0xFF4E342E);
  static const Color secondarySoftBeige = Color(0xFFF5F5F5);
  static const Color accentSkyBlue = Color(0xFF4FC3F7);
}

final ThemeData appThemeData = ThemeData(
  primaryColor: AppColors.primaryForestGreen,
  colorScheme: const ColorScheme.light(
    primary: AppColors.primaryForestGreen,
    secondary: AppColors.primarySunsetOrange,
    surface: AppColors.secondarySoftBeige,
    onPrimary: Colors.white,
    onSecondary: Colors.white,
    onSurface: AppColors.secondaryEarthBrown,
    error: Colors.red,
  ),
  scaffoldBackgroundColor: AppColors.secondarySoftBeige,
  textTheme: GoogleFonts.robotoTextTheme(
    ThemeData.light().textTheme,
  ).copyWith(
    displayLarge: GoogleFonts.lora(
        textStyle: ThemeData.light().textTheme.displayLarge, fontWeight: FontWeight.bold),
    displayMedium: GoogleFonts.lora(
        textStyle: ThemeData.light().textTheme.displayMedium, fontWeight: FontWeight.bold),
    displaySmall: GoogleFonts.lora(
        textStyle: ThemeData.light().textTheme.displaySmall, fontWeight: FontWeight.bold),
    headlineMedium: GoogleFonts.lora(
        textStyle: ThemeData.light().textTheme.headlineMedium, fontWeight: FontWeight.bold),
    headlineSmall: GoogleFonts.lora(
        textStyle: ThemeData.light().textTheme.headlineSmall, fontWeight: FontWeight.bold),
    titleLarge: GoogleFonts.lora(
        textStyle: ThemeData.light().textTheme.titleLarge, fontWeight: FontWeight.bold),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.primaryForestGreen,
    foregroundColor: Colors.white,
  ),
  buttonTheme: const ButtonThemeData(
    buttonColor: AppColors.primarySunsetOrange,
    textTheme: ButtonTextTheme.primary,
  ),
);
