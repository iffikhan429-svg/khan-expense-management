// ============================================================
// app_theme.dart — Khan Expense Management
// Premium fintech-inspired theme: dark & light modes
// ============================================================

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // ─── Brand Colors ─────────────────────────────────────────
  static const Color primaryColor    = Color(0xFF6C63FF); // Purple
  static const Color secondaryColor  = Color(0xFF03DAC6); // Teal
  static const Color accentColor     = Color(0xFFFF6584); // Coral
  static const Color successColor    = Color(0xFF4CAF50);
  static const Color warningColor    = Color(0xFFFFC107);
  static const Color errorColor      = Color(0xFFEF5350);
  static const Color infoColor       = Color(0xFF2196F3);

  // ─── Category Colors ──────────────────────────────────────
  static const List<Color> categoryColors = [
    Color(0xFF6C63FF), // Electricity
    Color(0xFFFF6584), // Gas
    Color(0xFF43C59E), // Grocery
    Color(0xFFFFAB40), // House
    Color(0xFF26C6DA), // Car
    Color(0xFFAB47BC), // Bike
    Color(0xFF42A5F5), // Internet
    Color(0xFFEF5350), // Debt
    Color(0xFF66BB6A), // Medical
    Color(0xFFFF7043), // Shopping
    Color(0xFFEC407A), // Outings
    Color(0xFF8D6E63), // Fuel
    Color(0xFF78909C), // Other
    Color(0xFF00BCD4), // Cashback
  ];

  // ─── Gradients ────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF9C63FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient incomeGradient = LinearGradient(
    colors: [Color(0xFF43C59E), Color(0xFF1DE9B6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient expenseGradient = LinearGradient(
    colors: [Color(0xFFFF6584), Color(0xFFFF8A65)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient balanceGradient = LinearGradient(
    colors: [Color(0xFF2C2C54), Color(0xFF474787)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ─── Dark Theme ───────────────────────────────────────────
  static ThemeData get darkTheme {
    const Color bg        = Color(0xFF121212);
    const Color surface   = Color(0xFF1E1E2E);
    const Color card      = Color(0xFF252537);
    const Color onSurface = Color(0xFFE0E0E0);
    const Color subtle    = Color(0xFF9E9E9E);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: bg,
      primaryColor: primaryColor,
      colorScheme: ColorScheme.dark(
        primary:   primaryColor,
        secondary: secondaryColor,
        surface:   surface,
        error:     errorColor,
        onPrimary: Colors.white,
        onSurface: onSurface,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme).copyWith(
        displayLarge:  const TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
        headlineMedium:const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        bodyLarge:     TextStyle(color: onSurface),
        bodyMedium:    TextStyle(color: subtle),
      ),
      cardTheme: CardTheme(
        color: card,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        elevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        titleTextStyle: GoogleFonts.poppins(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primaryColor,
        unselectedItemColor: subtle,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 8,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: card,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.white12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        labelStyle: TextStyle(color: subtle),
        hintStyle: TextStyle(color: subtle),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      dividerTheme: const DividerThemeData(color: Colors.white12, thickness: 1),
      extensions: [
        AppColors(
          cardColor: card,
          subtleText: subtle,
          surface2: const Color(0xFF2A2A3E),
        ),
      ],
    );
  }

  // ─── Light Theme ──────────────────────────────────────────
  static ThemeData get lightTheme {
    const Color bg        = Color(0xFFF5F6FA);
    const Color surface   = Color(0xFFFFFFFF);
    const Color card      = Color(0xFFFFFFFF);
    const Color onSurface = Color(0xFF1A1A2E);
    const Color subtle    = Color(0xFF6E7491);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: bg,
      primaryColor: primaryColor,
      colorScheme: ColorScheme.light(
        primary:   primaryColor,
        secondary: secondaryColor,
        surface:   surface,
        error:     errorColor,
        onPrimary: Colors.white,
        onSurface: onSurface,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme).copyWith(
        displayLarge:   const TextStyle(color: onSurface, fontWeight: FontWeight.w700),
        headlineMedium: const TextStyle(color: onSurface, fontWeight: FontWeight.w600),
        bodyLarge:      const TextStyle(color: onSurface),
        bodyMedium:     const TextStyle(color: subtle),
      ),
      cardTheme: CardTheme(
        color: card,
        elevation: 0,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        elevation: 0,
        centerTitle: false,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: GoogleFonts.poppins(
          color: onSurface,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: const IconThemeData(color: onSurface),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surface,
        selectedItemColor: primaryColor,
        unselectedItemColor: subtle,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 8,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFFF0F0F8),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryColor, width: 2),
        ),
        labelStyle: const TextStyle(color: subtle),
        hintStyle: const TextStyle(color: subtle),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 15),
        ),
      ),
      dividerTheme: const DividerThemeData(color: Color(0xFFEEEEEE), thickness: 1),
      extensions: [
        AppColors(
          cardColor: card,
          subtleText: subtle,
          surface2: const Color(0xFFF0F0F8),
        ),
      ],
    );
  }
}

/// Custom theme extension for extra colors
class AppColors extends ThemeExtension<AppColors> {
  final Color cardColor;
  final Color subtleText;
  final Color surface2;

  AppColors({
    required this.cardColor,
    required this.subtleText,
    required this.surface2,
  });

  @override
  AppColors copyWith({Color? cardColor, Color? subtleText, Color? surface2}) {
    return AppColors(
      cardColor:  cardColor  ?? this.cardColor,
      subtleText: subtleText ?? this.subtleText,
      surface2:   surface2   ?? this.surface2,
    );
  }

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    return AppColors(
      cardColor:  Color.lerp(cardColor,  other.cardColor,  t)!,
      subtleText: Color.lerp(subtleText, other.subtleText, t)!,
      surface2:   Color.lerp(surface2,   other.surface2,   t)!,
    );
  }
}
