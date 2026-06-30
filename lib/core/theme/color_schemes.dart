import 'package:flutter/material.dart';

class AppColorSchemes {
  AppColorSchemes._();

  // Brand Color
  static const Color seedColor = Color(0xFF2563EB);

  // =========================
  // Light Color Scheme
  // =========================

  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,

    primary: Color(0xFF2563EB),
    onPrimary: Color(0xFFFFFFFF),

    secondary: Color(0xFF3B82F6),
    onSecondary: Color(0xFFFFFFFF),

    error: Color(0xFFDC2626),
    onError: Color(0xFFFFFFFF),

    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF111827),

    primaryContainer: Color(0xFFDBEAFE),
    onPrimaryContainer: Color(0xFF1E3A8A),

    secondaryContainer: Color(0xFFE0F2FE),
    onSecondaryContainer: Color(0xFF0C4A6E),

    errorContainer: Color(0xFFFEE2E2),
    onErrorContainer: Color(0xFF7F1D1D),

    outline: Color(0xFFD1D5DB),
    shadow: Color(0xFF000000),

    inverseSurface: Color(0xFF1F2937),
    onInverseSurface: Color(0xFFFFFFFF),

    inversePrimary: Color(0xFF93C5FD),

    surfaceTint: Color(0xFF2563EB),
  );

  // =========================
  // Dark Color Scheme
  // =========================

  static const ColorScheme dark = ColorScheme(
    brightness: Brightness.dark,

    primary: Color(0xFF60A5FA),
    onPrimary: Color(0xFF0F172A),

    secondary: Color(0xFF93C5FD),
    onSecondary: Color(0xFF0F172A),

    error: Color(0xFFF87171),
    onError: Color(0xFF0F172A),

    surface: Color(0xFF121212),
    onSurface: Color(0xFFF9FAFB),

    primaryContainer: Color(0xFF1E3A8A),
    onPrimaryContainer: Color(0xFFDBEAFE),

    secondaryContainer: Color(0xFF0C4A6E),
    onSecondaryContainer: Color(0xFFE0F2FE),

    errorContainer: Color(0xFF7F1D1D),
    onErrorContainer: Color(0xFFFEE2E2),

    outline: Color(0xFF4B5563),
    shadow: Color(0xFF000000),

    inverseSurface: Color(0xFFF9FAFB),
    onInverseSurface: Color(0xFF111827),

    inversePrimary: Color(0xFF2563EB),

    surfaceTint: Color(0xFF60A5FA),
  );
}