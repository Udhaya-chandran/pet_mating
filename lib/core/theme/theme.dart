import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Colors from the "Curated Lineage" design system
  static const primary = Color(0xFF005DA7);
  static const primaryContainer = Color(0xFF2976C7);
  static const secondary = Color(0xFF994700);
  static const tertiary = Color(0xFFB60E3D);
  
  static const surface = Color(0xFFF8F9FA);
  static const surfaceContainerLow = Color(0xFFF3F4F5);
  static const surfaceContainerLowest = Color(0xFFFFFFFF);
  static const surfaceBright = Color(0xFFF8F9FA); // Usually with opacity
  
  static const onSurface = Color(0xFF191C1D);
  static const error = Color(0xFFBA1A1A);
  
  // Font Family via GoogleFonts
  static String? get fontFamily => GoogleFonts.poppins().fontFamily;

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      fontFamily: fontFamily,
      scaffoldBackgroundColor: surface,
      colorScheme: const ColorScheme.light(
        primary: primary,
        secondary: secondary,
        tertiary: tertiary,
        surface: surface,
        onSurface: onSurface,
        error: error,
      ),
      textTheme: const TextTheme(
        displayMedium: TextStyle(fontSize: 44, fontWeight: FontWeight.w700, color: onSurface),
        headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600, color: onSurface),
        titleMedium: TextStyle(fontSize: 18, fontWeight: FontWeight.w600, color: onSurface),
        bodyMedium: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: onSurface),
        labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: onSurface, letterSpacing: 0.5),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: primary.withValues(alpha: 0.2), width: 1),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }
}
