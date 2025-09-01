import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

/// App color palette constants for consistent styling
class AppColors {
  // Primary colors
  static const Color primaryBlue = Color(0xFF266AE1);
  static const Color lightBlue = Color(0xFFE6F0FF);
  static const Color primary = Color(0xFF266AE1);
  
  // Background colors
  static const Color background = Color(0xFFFFFFFF);
  static const Color secondaryBackground = Color(0xFFFFFFFF);
  
  // Text colors
  static const Color primaryText = Color(0xFF101213);
  static const Color secondaryText = Color(0xFF57636C);
  
  // Button colors
  static const Color buttonPrimary = Color(0xFFE53935);
  
  // Border and line colors
  static const Color lineColor = Color(0xFFE0E3E7);
  
  // Gradient colors
  static const List<Color> blueGradient = [
    Color(0xFFE6F0FF), 
    Color(0xFF266AE1),
  ];
}

/// Defines app theme settings 
class AppTheme {
  // Title styles
  static TextStyle get title1 => const TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryText,
  );
  
  static TextStyle get title2 => const TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.primaryText,
  );
  
  // Body text styles
  static TextStyle get bodyText1 => const TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: AppColors.primaryText,
  );
  
  static TextStyle get bodyText2 => const TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.secondaryText,
  );
  
  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: AppColors.primaryBlue,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryBlue,
        secondary: AppColors.buttonPrimary,
        background: AppColors.background,
      ),
      textTheme: TextTheme(
        displayLarge: title1,
        displayMedium: title2,
        bodyLarge: bodyText1,
        bodyMedium: bodyText2,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.buttonPrimary,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
