import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Dawn Patrol color tokens from UX design specification.
/// "Midnight Blue Dawn Patrol" -- OLED-native, high-contrast.
class DawnPatrolColors {
  DawnPatrolColors._();

  // Core palette
  static const Color surface = Color(0xFF000000);
  static const Color primary = Color(0xFF00B4D8);
  static const Color secondary = Color(0xFF90E0EF);
  static const Color success = Color(0xFF00F5D4);
  static const Color warning = Color(0xFFFFEEAD);
  static const Color error = Color(0xFFFF6B6B);

  // Text hierarchy
  static const Color onSurface = Color(0xFFFFFFFF);
  static const Color onSurfaceMuted = Color(0xFFB0B0B0);
  static const Color onPrimary = Color(0xFF000000);

  // Component-specific
  static const Color podBorder = Color(0xFF90E0EF);
  static const Color podBackground = Color(0xFF0A1628);
  static const Color divider = Color(0xFF1A1A2E);
}

/// Dawn Patrol theme builder using Material 3 with custom overrides.
class DawnPatrolTheme {
  DawnPatrolTheme._();

  static ThemeData get darkTheme {
    const colorScheme = ColorScheme.dark(
      surface: DawnPatrolColors.surface,
      primary: DawnPatrolColors.primary,
      secondary: DawnPatrolColors.secondary,
      error: DawnPatrolColors.error,
      onSurface: DawnPatrolColors.onSurface,
      onPrimary: DawnPatrolColors.onPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: DawnPatrolColors.surface,
      textTheme: _buildTextTheme(),
      appBarTheme: const AppBarTheme(
        backgroundColor: DawnPatrolColors.surface,
        foregroundColor: DawnPatrolColors.onSurface,
        elevation: 0,
        centerTitle: true,
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: DawnPatrolColors.surface,
        selectedItemColor: DawnPatrolColors.primary,
        unselectedItemColor: DawnPatrolColors.onSurfaceMuted,
      ),
      cardTheme: CardThemeData(
        color: DawnPatrolColors.podBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: const BorderSide(
            color: DawnPatrolColors.podBorder,
            width: 1,
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: DawnPatrolColors.primary,
          foregroundColor: DawnPatrolColors.onPrimary,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: DawnPatrolColors.secondary,
          side: const BorderSide(color: DawnPatrolColors.secondary, width: 1),
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: DawnPatrolColors.divider,
        thickness: 1,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: DawnPatrolColors.podBackground,
        contentTextStyle: GoogleFonts.inter(
          color: DawnPatrolColors.onSurface,
          fontSize: 14,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(4),
          side: const BorderSide(color: DawnPatrolColors.primary, width: 1),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  static TextTheme _buildTextTheme() {
    return TextTheme(
      // Headlines: Outfit
      displayLarge: GoogleFonts.outfit(
        fontSize: 57,
        fontWeight: FontWeight.w700,
        color: DawnPatrolColors.onSurface,
      ),
      displayMedium: GoogleFonts.outfit(
        fontSize: 45,
        fontWeight: FontWeight.w600,
        color: DawnPatrolColors.onSurface,
      ),
      displaySmall: GoogleFonts.outfit(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        color: DawnPatrolColors.onSurface,
      ),
      headlineLarge: GoogleFonts.outfit(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        color: DawnPatrolColors.onSurface,
      ),
      headlineMedium: GoogleFonts.outfit(
        fontSize: 28,
        fontWeight: FontWeight.w500,
        color: DawnPatrolColors.onSurface,
      ),
      headlineSmall: GoogleFonts.outfit(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: DawnPatrolColors.onSurface,
      ),
      // Titles: Outfit
      titleLarge: GoogleFonts.outfit(
        fontSize: 22,
        fontWeight: FontWeight.w500,
        color: DawnPatrolColors.onSurface,
      ),
      titleMedium: GoogleFonts.outfit(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: DawnPatrolColors.onSurface,
      ),
      titleSmall: GoogleFonts.outfit(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: DawnPatrolColors.onSurface,
      ),
      // Body: Inter
      bodyLarge: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: DawnPatrolColors.onSurface,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: DawnPatrolColors.onSurface,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: DawnPatrolColors.onSurfaceMuted,
      ),
      // Labels: Inter
      labelLarge: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: DawnPatrolColors.onSurface,
      ),
      labelMedium: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: DawnPatrolColors.onSurfaceMuted,
      ),
      labelSmall: GoogleFonts.inter(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: DawnPatrolColors.onSurfaceMuted,
      ),
    );
  }
}
