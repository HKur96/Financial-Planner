import 'package:flutter/material.dart';

/// Lumea Finance Design System — Color Tokens
/// Source: Stitch Design System "Lumea Finance"
abstract class AppColors {
  // Primary (Growth Green)
  static const Color primary = Color(0xFF1A6D00);
  static const Color primaryContainer = Color(0xFF4CDF20);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF155D00);
  static const Color primaryFixed = Color(0xFF7AFF53);
  static const Color primaryFixedDim = Color(0xFF50E325);
  static const Color onPrimaryFixed = Color(0xFF042100);
  static const Color onPrimaryFixedVariant = Color(0xFF125200);
  static const Color inversePrimary = Color(0xFF50E325);

  // Secondary
  static const Color secondary = Color(0xFF206D08);
  static const Color secondaryContainer = Color(0xFFA4F785);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF277310);
  static const Color secondaryFixed = Color(0xFFA4F785);
  static const Color secondaryFixedDim = Color(0xFF89DA6C);
  static const Color onSecondaryFixed = Color(0xFF042100);
  static const Color onSecondaryFixedVariant = Color(0xFF125200);

  // Tertiary (Soft Rose — for Expense tracking)
  static const Color tertiary = Color(0xFF8C4964);
  static const Color tertiaryContainer = Color(0xFFFFABC9);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color onTertiaryContainer = Color(0xFF7B3B55);
  static const Color tertiaryFixed = Color(0xFFFFD9E4);
  static const Color tertiaryFixedDim = Color(0xFFFFB0CC);
  static const Color onTertiaryFixed = Color(0xFF3A0620);
  static const Color onTertiaryFixedVariant = Color(0xFF70324C);

  // Error
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color onErrorContainer = Color(0xFF93000A);

  // Surface Hierarchy (Tonal Layering — no borders)
  static const Color surface = Color(0xFFFAF8FF);
  static const Color surfaceBright = Color(0xFFFAF8FF);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF2F3FD);
  static const Color surfaceContainer = Color(0xFFEDEDF7);
  static const Color surfaceContainerHigh = Color(0xFFE7E7F1);
  static const Color surfaceContainerHighest = Color(0xFFE1E2EC);
  static const Color surfaceDim = Color(0xFFD9D9E3);
  static const Color surfaceVariant = Color(0xFFE1E2EC);
  static const Color surfaceTint = Color(0xFF1A6D00);

  // On-Surface
  static const Color onSurface = Color(0xFF191B22);
  static const Color onSurfaceVariant = Color(0xFF3D4A37);
  static const Color inverseSurface = Color(0xFF2E3038);
  static const Color inverseOnSurface = Color(0xFFF0F0FA);

  // Outline
  static const Color outline = Color(0xFF6D7B65);
  static const Color outlineVariant = Color(0xFFBCCBB1);

  // Background
  static const Color background = Color(0xFFFAF8FF);
  static const Color onBackground = Color(0xFF191B22);

  // Gradient helpers
  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryContainer],
  );
}
