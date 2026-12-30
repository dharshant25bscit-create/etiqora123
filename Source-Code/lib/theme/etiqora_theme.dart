import 'package:flutter/material.dart';

class EtiqoraColors {
  static const Color ivory = Color(0xFFFAF7F2);
  static const Color parchment = Color(0xFFF4EDE2);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color midnightInk = Color(0xFF1A2634);
  static const Color midnightInkSoft = Color(0xFF283A4E);
  static const Color heritageGold = Color(0xFFC27D38);
  static const Color champagneGold = Color(0xFFF3C892);
  static const Color warmSand = Color(0xFFF1E8DC);
  static const Color deepSage = Color(0xFF3E6354);
  static const Color terracotta = Color(0xFFA64F38);
  static const Color mutedSlate = Color(0xFF5D6670);
  static const Color hairline = Color(0xFFE6DDD0);
}

class EtiqoraRadii {
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 22;
  static const double xl = 28;
  static const double pill = 999;
}

class EtiqoraTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: EtiqoraColors.midnightInk,
      brightness: Brightness.light,
      primary: EtiqoraColors.midnightInk,
      onPrimary: Colors.white,
      secondary: EtiqoraColors.heritageGold,
      onSecondary: Colors.white,
      tertiary: EtiqoraColors.deepSage,
      surface: EtiqoraColors.surface,
      outline: EtiqoraColors.hairline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: EtiqoraColors.ivory,
      dividerColor: EtiqoraColors.hairline,
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: EtiqoraColors.ivory,
        foregroundColor: EtiqoraColors.midnightInk,
        elevation: 0,
        scrolledUnderElevation: 0.6,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: EtiqoraColors.midnightInk,
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.35,
          height: 1.2,
        ),
        iconTheme: IconThemeData(
          color: EtiqoraColors.midnightInk,
          size: 22,
        ),
      ),
      cardTheme: CardThemeData(
        color: EtiqoraColors.surface,
        elevation: 0,
        shadowColor: EtiqoraColors.midnightInk.withValues(alpha: 0.06),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EtiqoraRadii.lg),
          side: const BorderSide(color: EtiqoraColors.hairline),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: EtiqoraColors.midnightInk,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EtiqoraRadii.md),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: EtiqoraColors.midnightInk,
          side: const BorderSide(color: EtiqoraColors.hairline, width: 1.2),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(EtiqoraRadii.md),
          ),
          textStyle: const TextStyle(
            fontSize: 14.5,
            fontWeight: FontWeight.w600,
          ),
        ),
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
          borderRadius: BorderRadius.circular(EtiqoraRadii.pill),
          side: BorderSide.none,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: EtiqoraColors.midnightInk,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EtiqoraRadii.md),
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w700,
          color: EtiqoraColors.midnightInk,
          letterSpacing: -0.65,
          height: 1.18,
        ),
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: EtiqoraColors.midnightInk,
          letterSpacing: -0.35,
          height: 1.25,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: EtiqoraColors.midnightInk,
          letterSpacing: -0.1,
          height: 1.32,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          color: EtiqoraColors.midnightInk,
          height: 1.55,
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
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EtiqoraRadii.md),
          borderSide: const BorderSide(color: EtiqoraColors.hairline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EtiqoraRadii.md),
          borderSide: const BorderSide(color: EtiqoraColors.hairline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EtiqoraRadii.md),
          borderSide:
              const BorderSide(color: EtiqoraColors.heritageGold, width: 1.6),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(EtiqoraRadii.md),
          borderSide:
              const BorderSide(color: EtiqoraColors.terracotta, width: 1.2),
        ),
      ),
    );
  }
}
