import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Primary coffee palette
  static const Color primaryBrown = Color(0xFF6F4E37);      // Rich brown
  static const Color secondaryBeige = Color(0xFFD2B48C);    // Tan/beige
  static const Color accentCream = Color(0xFFF5DEB3);       // Cream
  static const Color darkBrown = Color(0xFF4B2E05);         // Dark brown

  // Extended coffee palette
  static const Color lightBrown = Color(0xFF8B6B4A);        // Medium brown
  static const Color outlineVariantLight = Color(0x808B6B4A); // light brown with opacity for outline
  static const Color paleCream = Color(0xFFFDFBF7);         // Very light cream
  static const Color warmBeige = Color(0xFFEBE3D2);         // Warm beige
  static const Color espresso = Color(0xFF2C1B18);          // Deep espresso

  // Semantic colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFE53935);
  static const Color info = Color(0xFF2196F3);

  // Neutral colors
  static const Color surface = paleCream;
  static const Color background = Colors.white;
  static const Color onSurface = espresso;
  static const Color onBackground = espresso;
  static const Color onSurfaceVariant = lightBrown;
  static Color get shadow => espresso.withValues(alpha:  0.1);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      // Color scheme
      colorScheme: const ColorScheme.light(
        primary: AppColors.primaryBrown,
        onPrimary: AppColors.paleCream,
        primaryContainer: AppColors.warmBeige,
        onPrimaryContainer: AppColors.darkBrown,

        secondary: AppColors.secondaryBeige,
        onSecondary: AppColors.espresso,
        secondaryContainer: AppColors.accentCream,
        onSecondaryContainer: AppColors.darkBrown,

        tertiary: AppColors.lightBrown,
        onTertiary: AppColors.paleCream,

        error: AppColors.error,
        onError: Colors.white,

        surface: AppColors.surface,
        onSurface: AppColors.onSurface,
        surfaceVariant: AppColors.warmBeige,
        onSurfaceVariant: AppColors.lightBrown,

        outline: AppColors.secondaryBeige,
        outlineVariant: AppColors.outlineVariantLight,

        background: AppColors.background,
        onBackground: AppColors.onBackground,

        shadow: Color(0x1F2C1B18), // espresso with opacity
      ),

      // Typography
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(
        displayLarge: GoogleFonts.poppins(
          fontSize: 57,
          fontWeight: FontWeight.w400,
          letterSpacing: -0.25,
          color: AppColors.onBackground,
        ),
        displayMedium: GoogleFonts.poppins(
          fontSize: 45,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          color: AppColors.onBackground,
        ),
        displaySmall: GoogleFonts.poppins(
          fontSize: 36,
          fontWeight: FontWeight.w400,
          color: AppColors.onBackground,
        ),
        headlineLarge: GoogleFonts.poppins(
          fontSize: 32,
          fontWeight: FontWeight.w400,
          letterSpacing: 0,
          color: AppColors.onBackground,
        ),
        headlineMedium: GoogleFonts.poppins(
          fontSize: 28,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.25,
          color: AppColors.onBackground,
        ),
        headlineSmall: GoogleFonts.poppins(
          fontSize: 24,
          fontWeight: FontWeight.w500,
          color: AppColors.onBackground,
        ),
        titleLarge: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          letterSpacing: 0,
          color: AppColors.onBackground,
        ),
        titleMedium: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
          color: AppColors.onBackground,
        ),
        titleSmall: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          color: AppColors.onBackground,
        ),
        bodyLarge: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.5,
          color: AppColors.onSurface,
        ),
        bodyMedium: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.25,
          color: AppColors.onSurface,
        ),
        bodySmall: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.4,
          color: AppColors.onSurface,
        ),
        labelLarge: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          color: AppColors.onSurface,
        ),
        labelMedium: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          color: AppColors.onSurface,
        ),
        labelSmall: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          color: AppColors.onSurface,
        ),
      ),

      // App bar
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.onSurface,
        elevation: 0,
        shadowColor: AppColors.shadow,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        actionsIconTheme: const IconThemeData(
          color: AppColors.primaryBrown,
        ),
      ),

      // Card theme
      cardTheme: const CardThemeData(
        color: AppColors.surface,
        shadowColor: Color(0x1F000000),
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
      ),

      // Button themes
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBrown,
          foregroundColor: AppColors.paleCream,
          elevation: 2,
          shadowColor: AppColors.shadow,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.secondaryBeige,
          foregroundColor: AppColors.espresso,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.warmBeige.withValues(alpha:  0.3),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.secondaryBeige),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.secondaryBeige.withValues(alpha:  0.5)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primaryBrown, width: 2),
        ),
        labelStyle: GoogleFonts.poppins(
          color: AppColors.lightBrown,
          fontSize: 16,
        ),
        hintStyle: GoogleFonts.poppins(
          color: AppColors.lightBrown.withValues(alpha:  0.7),
          fontSize: 16,
        ),
      ),

      // Floating action button
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: AppColors.primaryBrown,
        foregroundColor: AppColors.paleCream,
      ),

      // Bottom navigation bar
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primaryBrown,
        unselectedItemColor: AppColors.lightBrown,
        selectedLabelStyle: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
        unselectedLabelStyle: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w400,
        ),
      ),

      // Divider
      dividerTheme: const DividerThemeData(
        color: AppColors.secondaryBeige,
        thickness: 1,
        space: 1,
      ),

      // Icon theme
      iconTheme: const IconThemeData(
        color: AppColors.primaryBrown,
        size: 24,
      ),

      // Progress indicator
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primaryBrown,
        linearTrackColor: AppColors.secondaryBeige,
      ),
    );
  }

  // Extension method to easily access custom colors
  static ColorScheme get colorScheme => lightTheme.colorScheme;
}