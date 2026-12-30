import 'package:flutter/material.dart';

class EtiqoraColors {
  static const Color ivory = Color(0xFFFAF7F2);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color midnightInk = Color(0xFF1E2A3A);
  static const Color heritageGold = Color(0xFFC27D38);
  static const Color warmSand = Color(0xFFF1E8DC);
  static const Color deepSage = Color(0xFF4A6B5D);
  static const Color terracotta = Color(0xFFA8553F);
  static const Color mutedSlate = Color(0xFF5E6772);
  static const Color hairline = Color(0xFFE8E0D5);
}

class EtiqoraTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: EtiqoraColors.midnightInk,
      brightness: Brightness.light,
      primary: EtiqoraColors.midnightInk,
      secondary: EtiqoraColors.heritageGold,
      tertiary: EtiqoraColors.deepSage,
      surface: EtiqoraColors.surface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: EtiqoraColors.ivory,
      appBarTheme: const AppBarTheme(
        backgroundColor: EtiqoraColors.ivory,
        foregroundColor: EtiqoraColors.midnightInk,
        elevation: 0,
        scrolledUnderElevation: 0.5,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: EtiqoraColors.midnightInk,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardTheme(
        color: EtiqoraColors.surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: EtiqoraColors.hairline),
        ),
        margin: EdgeInsets.zero,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: EtiqoraColors.warmSand,
        selectedColor: EtiqoraColors.midnightInk,
        labelStyle: const TextStyle(
          color: EtiqoraColors.midnightInk,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(999),
          side: BorderSide.none,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: EtiqoraColors.midnightInk,
          letterSpacing: -0.6,
          height: 1.2,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: EtiqoraColors.midnightInk,
          letterSpacing: -0.3,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: EtiqoraColors.midnightInk,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          color: EtiqoraColors.midnightInk,
          height: 1.5,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: EtiqoraColors.mutedSlate,
          height: 1.5,
        ),
        labelLarge: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.4,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: EtiqoraColors.surface,
        hintStyle: const TextStyle(color: EtiqoraColors.mutedSlate),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: EtiqoraColors.hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: EtiqoraColors.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: EtiqoraColors.heritageGold, width: 1.5),
        ),
      ),
    );
  }
}
