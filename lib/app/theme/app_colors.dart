import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Factory Monitoring Theme Tokens
  static const Color primary = Color(0xFF2563EB); // Factory Brand Blue
  static const Color primaryDark = Color(0xFF1D4ED8); // Darker Blue
  static const Color secondary = Color(0xFF1E40AF); // Secondary Blue
  static const Color headingGreen = Color(0xFF1E3A8A); // Distinct header tone (Navy Blue)
  static const Color primaryText = Color(0xFF111827); // Dark header text
  static const Color textPrimary = Color(0xFF111827); // Alias
  static const Color secondaryText = Color(0xFF4B5563); // Gray text
  static const Color textSecondary = Color(0xFF4B5563); // Alias
  static const Color placeholder = Color(0xFF9CA3AF); // Placeholder gray
  static const Color textMuted = Color(0xFF9CA3AF); // Alias
  static const Color border = Color(0xFFE5E7EB); // Border light
  static const Color lightSurface = Color(0xFFF9FAFB); // Surface light
  static const Color background = Color(0xFFFFFFFF); // Page background
  static const Color surface = Color(0xFFFFFFFF); // Card white

  // Accent & Status
  static const Color success = Color(0xFF16A34A);
  static const Color warning = Color(0xFFEAB308);
  static const Color error = Color(0xFFDC2626);
  static const Color info = Color(0xFF0284C7);

  // Active / Selection states
  static const Color activeNavBg = Color(0xFFEFF6FF);
  static const Color activeNavItem = Color(0xFF2563EB);
  static const Color inactiveNavItem = Color(0xFF64748B);
}
