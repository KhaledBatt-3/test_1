import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme(Locale locale) {
    return ThemeData(
      // ... existing light theme ...
      useMaterial3: true,
      colorScheme: ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.primary,
        onPrimary: AppColors.onPrimary,
        secondary: AppColors.secondary,
        onSecondary: AppColors.onSecondary,
        error: AppColors.error,
        onError: Colors.white,
        surface: Colors.white,
        onSurface: AppColors.textPrimary,
        background: AppColors.backgroundMiddle,
        onBackground: AppColors.textPrimary,
      ),
      scaffoldBackgroundColor: Colors.white, // Explicitly White for premium feel
      textTheme: _buildTextTheme(AppColors.textPrimary, locale),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.backgroundMiddle, // Lighter background
        labelStyle: (locale.languageCode == 'ar' ? GoogleFonts.almarai : GoogleFonts.outfit)(
          color: AppColors.textPrimary,
        ),
        selectedColor: AppColors.primary.withOpacity(0.15), // Softer selection
        secondarySelectedColor: AppColors.primary.withOpacity(0.15),
        side: BorderSide(color: AppColors.border), // Subtle border
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }

  static ThemeData darkTheme(Locale locale) {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      cardColor: const Color(0xFF1E1E2C), // Midnight/Dark Grey for cards
      canvasColor: const Color(0xFF121212), // Background
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.secondary,
        onSecondary: Colors.white,
        error: AppColors.error,
        onError: Colors.white,
        surface: Color(0xFF1E1E2C), // Matches card color
        onSurface: Colors.white,
        background: Color(0xFF121212),
        onBackground: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFF121212),
      textTheme: _buildTextTheme(Colors.white, locale),
      iconTheme: const IconThemeData(color: Colors.white),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: Color(0xFF1E1E2C),
        modalBackgroundColor: Color(0xFF1E1E2C),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: const Color(0xFF2C2C3E), // Existing dark bg
        labelStyle: (locale.languageCode == 'ar' ? GoogleFonts.almarai : GoogleFonts.outfit)(
          color: Colors.white,
        ),
        selectedColor: AppColors.primary.withOpacity(0.3), // Lighter selection
        secondarySelectedColor: AppColors.primary.withOpacity(0.3),
        side: BorderSide(color: Colors.white.withOpacity(0.1)), // Subtle border
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF2C2C3E),
        hintStyle: const TextStyle(color: Colors.grey),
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
          borderSide: const BorderSide(color: AppColors.primary, width: 2),
        ),
      ),
    );
  }

  static TextTheme _buildTextTheme(Color color, Locale locale) {
    final useCairo = locale.languageCode == 'ar';
    final textTheme = useCairo ? GoogleFonts.almaraiTextTheme() : GoogleFonts.outfitTextTheme();
    
    return textTheme.apply(
      bodyColor: color,
      displayColor: color,
    ).copyWith(
      displayLarge: (useCairo ? GoogleFonts.almarai : GoogleFonts.outfit)(fontSize: 56, fontWeight: FontWeight.w800, color: color),
      displayMedium: (useCairo ? GoogleFonts.almarai : GoogleFonts.outfit)(fontSize: 32, fontWeight: FontWeight.bold, color: color),
      headlineLarge: (useCairo ? GoogleFonts.almarai : GoogleFonts.outfit)(fontSize: 24, fontWeight: FontWeight.w600, color: color),
      headlineMedium: (useCairo ? GoogleFonts.almarai : GoogleFonts.outfit)(fontSize: 20, fontWeight: FontWeight.w600, color: color),
      headlineSmall: (useCairo ? GoogleFonts.almarai : GoogleFonts.outfit)(fontSize: 18, fontWeight: FontWeight.bold, color: color),
      bodyLarge: (useCairo ? GoogleFonts.almarai : GoogleFonts.outfit)(fontSize: 16, fontWeight: FontWeight.normal, color: color),
      bodyMedium: (useCairo ? GoogleFonts.almarai : GoogleFonts.outfit)(fontSize: 14, fontWeight: FontWeight.normal, color: color),
      labelLarge: (useCairo ? GoogleFonts.almarai : GoogleFonts.outfit)(fontSize: 14, fontWeight: FontWeight.w600, color: color),
    );
  }
}
