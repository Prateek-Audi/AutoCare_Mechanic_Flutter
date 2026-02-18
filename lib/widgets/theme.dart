import 'package:flutter/material.dart';

class MaterialTheme {
  final TextTheme textTheme;

  const MaterialTheme(this.textTheme);

  // Color constant for primary color
  static const Color primaryColor = Color(0xFF3B2B98);

  // Light Color Scheme
  static ColorScheme lightScheme() {
    return const ColorScheme(
      brightness: Brightness.light,
      primary: primaryColor,  // Updated to use primary color
      surfaceTint: primaryColor,
      onPrimary: Colors.white,
      primaryContainer: Color(0xFFD1C4E9),  // Light shade of primary
      onPrimaryContainer: primaryColor,
      secondary: primaryColor,
      onSecondary: Colors.white,
      secondaryContainer: Color(0xFFD1C4E9),
      onSecondaryContainer: primaryColor,
      tertiary: Color(0xFF9575CD),  // Slight variation for tertiary
      onTertiary: Colors.white,
      tertiaryContainer: Color(0xFFE1BEE7),
      onTertiaryContainer: Color(0xFF4A148C),
      error: Colors.red,
      onError: Colors.white,
      errorContainer: Color(0xFFD32F2F),
      onErrorContainer: Colors.white,
      surface: Colors.white,
      onSurface: Color(0xFF1C1B1F),
      onSurfaceVariant: Color(0xFF4A4A4A),
      outline: Color(0xFF79747E),
      outlineVariant: Color(0xFFD1C4E9),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: Color(0xFF2D2D2D),
      inversePrimary: Color(0xFF8E8E8E),
      primaryFixed: Color(0xFFD1C4E9),
      onPrimaryFixed: primaryColor,
      secondaryFixed: Color(0xFFD1C4E9),
      onSecondaryFixed: primaryColor,
      surfaceDim: Color(0xFFF4F4F4),
      surfaceBright: Colors.white,
      surfaceContainer: Color(0xFFECECEC),
      surfaceContainerHigh: Color(0xFFE0E0E0),
    );
  }

  ThemeData light() {
    return theme(lightScheme());
  }

  // Dark Color Scheme
  static ColorScheme darkScheme() {
    return const ColorScheme(
      brightness: Brightness.dark,
      primary: primaryColor,  // Updated to use primary color
      surfaceTint: primaryColor,
      onPrimary: Color(0xFFBB86FC),
      primaryContainer: Color(0xFF3700B3),  // Darker version of primary
      onPrimaryContainer: Color(0xFFEDE7F6),
      secondary: primaryColor,
      onSecondary: Color(0xFFBB86FC),
      secondaryContainer: Color(0xFF3700B3),
      onSecondaryContainer: Color(0xFFEDE7F6),
      tertiary: Color(0xFF9575CD),
      onTertiary: Color(0xFFD1C4E9),
      tertiaryContainer: Color(0xFF512DA8),
      onTertiaryContainer: Color(0xFFCE93D8),
      error: Color(0xFFCF6679),
      onError: Color(0xFFB00020),
      errorContainer: Color(0xFFB00020),
      onErrorContainer: Color(0xFFCF6679),
      surface: Color(0xFF121212),
      onSurface: Color(0xFFE0E0E0),
      onSurfaceVariant: Color(0xFF4A4A4A),
      outline: Color(0xFF979797),
      outlineVariant: Color(0xFF8E8E8E),
      shadow: Colors.black,
      scrim: Colors.black,
      inverseSurface: Color(0xFF1E1E1E),
      inversePrimary: Color(0xFF8A2BE2),
      primaryFixed: Color(0xFF3700B3),
      onPrimaryFixed: Color(0xFFEDE7F6),
      secondaryFixed: Color(0xFF3700B3),
      onSecondaryFixed: Color(0xFFEDE7F6),
      surfaceDim: Color(0xFF1C1C1E),
      surfaceBright: Color(0xFF2C2C2E),
      surfaceContainer: Color(0xFF232323),
      surfaceContainerHigh: Color(0xFF2E2E2E),
    );
  }

  ThemeData dark() {
    return theme(darkScheme());
  }

  // Common theme generation
  ThemeData theme(ColorScheme colorScheme) => ThemeData(
    useMaterial3: true,
    brightness: colorScheme.brightness,
    colorScheme: colorScheme,
    textTheme: textTheme.apply(
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    ),
    scaffoldBackgroundColor: colorScheme.background,
    canvasColor: colorScheme.surface,
  );
}
