import 'package:flutter/material.dart';

class AppTheme {
  // Color Palette from Figma Reference
  static const Color primary = Color(0xFF1E3A8A); // Deep Navy/Royal Blue
  static const Color background = Color(
    0xFFF8FAFC,
  ); // Cool Gray/Off-white Canvas
  static const Color surface = Color(0xFFFFFFFF); // Clean White Cards
  static const Color textPrimary = Color(0xFF0F172A); // Near Black for Headers
  static const Color textSecondary = Color(
    0xFF475569,
  ); // Slate Gray for Body Text
  static const Color inputFill = Color(0xFFE2E8F0); // Soft Grey for Form Fields
  static const Color border = Color(0xFFF1F5F9); // Ultra soft card borders
  static const Color danger = Color(0xFFDC2626); // Deep Red for Delete

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.light(
        primary: primary,
        surface: surface,
        error: danger,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        elevation: 0,
        iconTheme: IconThemeData(color: primary),
        titleTextStyle: TextStyle(
          color: primary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      // Styling the input fields exactly as shown in the forms
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(
          0xFFE5E7EB,
        ).withOpacity(0.6), // Light grey background
        labelStyle: const TextStyle(
          color: textSecondary,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none, // Borderless grey pill shape
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primary, width: 1.5),
        ),
      ),
    );
  }
}
