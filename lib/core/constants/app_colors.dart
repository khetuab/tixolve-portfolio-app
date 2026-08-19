import 'package:flutter/material.dart';

/// Tixolve brand palette — Blue / White / Black,
/// with a subtle Ethiopian-inspired gold accent used sparingly.
class AppColors {
  AppColors._();

  // Core brand
  static const Color deepBlue = Color(0xFF0A1C3D);
  static const Color primaryBlue = Color(0xFF1657D0);
  static const Color skyBlue = Color(0xFF3B82F6);
  static const Color black = Color(0xFF0B0B0D);
  static const Color charcoal = Color(0xFF1A1B1E);
  static const Color white = Color(0xFFFFFFFF);
  static const Color offWhite = Color(0xFFF6F8FB);
  static const Color lightGray = Color(0xFFE7EAF0);
  static const Color midGray = Color(0xFF8A90A2);

  // Subtle Ethiopian-inspired accent (used sparingly: badges, highlights)
  static const Color accentGold = Color(0xFFF2B705);
  static const Color accentGreen = Color(0xFF0E8A4D);

  // Gradients
  static const LinearGradient heroGradientLight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryBlue, deepBlue],
  );

  static const LinearGradient heroGradientDark = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0F1F3D), black],
  );

  static const LinearGradient accentLine = LinearGradient(
    colors: [accentGold, primaryBlue],
  );

  static Color glass(bool isDark) =>
      (isDark ? white : black).withOpacity(0.06);
}
