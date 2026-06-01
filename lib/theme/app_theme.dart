import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Brand & Accent Colors
  static const Color primary = Color(0xFF280357);
  static const Color primaryContainer = Color(0xFF3E206D);
  static const Color onPrimary = Colors.white;
  static const Color onPrimaryContainer = Color(0xFFAD8EDE);
  
  static const Color secondary = Color(0xFF5C5D6E);
  static const Color secondaryContainer = Color(0xFFE1E1F5);
  static const Color onSecondary = Colors.white;
  static const Color onSecondaryContainer = Color(0xFF626374);
  
  static const Color tertiary = Color(0xFF070070);
  static const Color tertiaryContainer = Color(0xFF1203AC);
  
  // Neutral Canvas & Surface Layers
  static const Color background = Color(0xFFF8F9FA); // Off-White Canvas
  static const Color surface = Color(0xFFF8F9FA);
  static const Color surfaceLowest = Color(0xFFFFFFFF); // White Interactive Cards
  static const Color surfaceContainerLow = Color(0xFFF3F4F5);
  static const Color surfaceContainer = Color(0xFFEDEEEF);
  static const Color surfaceContainerHigh = Color(0xFFE7E8E9);
  static const Color surfaceContainerHighest = Color(0xFFE1E3E4);
  
  // Text & Borders
  static const Color onBackground = Color(0xFF191C1D);
  static const Color onSurface = Color(0xFF191C1D);
  static const Color onSurfaceVariant = Color(0xFF4A4550);
  
  static const Color outline = Color(0xFF7B7581);
  static const Color outlineVariant = Color(0xFFCCC4D1);
  
  // Status Colors (Desaturated Premium)
  static const Color success = Color(0xFF2E7D32);
  static const Color successContainer = Color(0xFFE8F5E9);
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color warning = Color(0xFFFFB300);
}

class AppTheme {
  // Brand Shape Radii
  static const double radiusSmall = 4.0;
  static const double radiusDefault = 8.0;   // Buttons, small cards, inputs
  static const double radiusMedium = 12.0;  // Medium containers
  static const double radiusLarge = 16.0;   // Property cards, carousels, bottom sheets
  static const double radiusFull = 9999.0;  // Pill shapes (status, bookmark icons)

  // Ambient Shadow - Level 1 (Diffused, subtle Indigo 5% opacity)
  static List<BoxShadow> get shadowLevel1 => [
    BoxShadow(
      color: const Color(0xFF280357).withOpacity(0.05),
      blurRadius: 15,
      offset: const Offset(0, 4),
    ),
  ];

  // Ambient Shadow - Level 2 (Deeper, Lavender/Indigo 10% opacity)
  static List<BoxShadow> get shadowLevel2 => [
    BoxShadow(
      color: const Color(0xFF280357).withOpacity(0.1),
      blurRadius: 30,
      offset: const Offset(0, 10),
    ),
  ];

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        primaryContainer: AppColors.primaryContainer,
        onPrimaryContainer: AppColors.onPrimaryContainer,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        secondaryContainer: AppColors.secondaryContainer,
        onSecondaryContainer: AppColors.onSecondaryContainer,
        tertiary: AppColors.tertiary,
        onTertiary: Colors.white,
        tertiaryContainer: AppColors.tertiaryContainer,
        error: AppColors.error,
        onError: Colors.white,
        background: AppColors.background,
        onBackground: AppColors.onBackground,
        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        surfaceVariant: AppColors.surfaceContainer,
        onSurfaceVariant: AppColors.onSurfaceVariant,
        outline: AppColors.outline,
        outlineVariant: AppColors.outlineVariant,
      ),
      scaffoldBackgroundColor: AppColors.background,
      
      // Global Text Theme - Manrope
      textTheme: GoogleFonts.manropeTextTheme(
        TextTheme(
          displayLarge: GoogleFonts.manrope(
            fontSize: 48,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.02,
            height: 1.16,
          ),
          headlineLarge: GoogleFonts.manrope(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.01,
            height: 1.25,
          ),
          headlineMedium: GoogleFonts.manrope(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            height: 1.33,
          ),
          headlineSmall: GoogleFonts.manrope(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
          bodyLarge: GoogleFonts.manrope(
            fontSize: 18,
            fontWeight: FontWeight.w400,
            height: 1.55,
          ),
          bodyMedium: GoogleFonts.manrope(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
          bodySmall: GoogleFonts.manrope(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 1.42,
          ),
          labelLarge: GoogleFonts.manrope(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            height: 1.33,
          ),
          labelSmall: GoogleFonts.manrope(
            fontSize: 10,
            fontWeight: FontWeight.w500,
            height: 1.4,
          ),
        ),
      ),

      // Input Decoration Theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surfaceLowest,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusDefault),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusDefault),
          borderSide: const BorderSide(color: AppColors.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusDefault),
          borderSide: const BorderSide(color: AppColors.primaryContainer, width: 2),
        ),
        hintStyle: TextStyle(
          color: AppColors.outlineVariant.withOpacity(0.8),
          fontSize: 14,
        ),
      ),

      // Button Themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.onPrimary,
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusDefault),
          ),
          textStyle: GoogleFonts.manrope(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
          elevation: 2,
        ),
      ),
      
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary),
          minimumSize: const Size.fromHeight(48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusDefault),
          ),
          textStyle: GoogleFonts.manrope(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.primary,
          textStyle: GoogleFonts.manrope(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      // Bottom Navigation Theme
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.surfaceLowest,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.onSecondaryContainer,
        selectedLabelStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.w600),
        unselectedLabelStyle: TextStyle(fontSize: 10, fontWeight: FontWeight.w500),
        type: BottomNavigationBarType.fixed,
        elevation: 10,
      ),
    );
  }
}
