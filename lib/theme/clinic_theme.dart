import 'package:flutter/material.dart';

class ClinicColors {
  static const Color canvas = Color(0xFFFAF8F5);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceTint = Color(0xFFF1F6F5);
  static const Color surfaceWarm = Color(0xFFF4EFE8);

  static const Color primary = Color(0xFF0D5C5B);
  static const Color primaryDark = Color(0xFF083F3E);
  static const Color primarySoft = Color(0xFFE3F0EE);

  static const Color accent = Color(0xFFC59B5F);
  static const Color accentSoft = Color(0xFFF8F1E5);

  static const Color ink = Color(0xFF162423);
  static const Color inkMuted = Color(0xFF4F6260);
  static const Color inkSubtle = Color(0xFF7B8E8C);
  static const Color border = Color(0xFFE4E0D8);
  static const Color borderTeal = Color(0xFFCDE0DD);
}

class ClinicTypography {
  static const String serifFamily = 'Cormorant Garamond';
  static const String sansFamily = 'Plus Jakarta Sans';

  static TextStyle display(double size, {Color color = ClinicColors.ink}) {
    return TextStyle(
      fontFamily: serifFamily,
      fontFamilyFallback: const ['Georgia', 'Times New Roman', 'serif'],
      fontSize: size,
      fontWeight: FontWeight.w600,
      height: 1.08,
      letterSpacing: -0.5,
      color: color,
    );
  }

  static TextStyle heading(double size, {Color color = ClinicColors.ink}) {
    return TextStyle(
      fontFamily: serifFamily,
      fontFamilyFallback: const ['Georgia', 'serif'],
      fontSize: size,
      fontWeight: FontWeight.w600,
      height: 1.18,
      letterSpacing: -0.2,
      color: color,
    );
  }

  static TextStyle eyebrow({Color color = ClinicColors.primary}) {
    return TextStyle(
      fontFamily: sansFamily,
      fontSize: 12,
      fontWeight: FontWeight.w700,
      letterSpacing: 1.8,
      color: color,
    );
  }

  static TextStyle body(
    double size, {
    Color color = ClinicColors.inkMuted,
    FontWeight weight = FontWeight.w400,
    double height = 1.65,
  }) {
    return TextStyle(
      fontFamily: sansFamily,
      fontSize: size,
      fontWeight: weight,
      height: height,
      color: color,
    );
  }
}

ThemeData buildClinicTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: ClinicColors.canvas,
    fontFamily: ClinicTypography.sansFamily,
    colorScheme: const ColorScheme.light(
      primary: ClinicColors.primary,
      onPrimary: Colors.white,
      secondary: ClinicColors.accent,
      onSecondary: Colors.white,
      surface: ClinicColors.surface,
      onSurface: ClinicColors.ink,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ClinicColors.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        textStyle: const TextStyle(
          fontFamily: ClinicTypography.sansFamily,
          fontSize: 15,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: ClinicColors.primary,
        side: const BorderSide(color: ClinicColors.primary, width: 1.3),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 18),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
        textStyle: const TextStyle(
          fontFamily: ClinicTypography.sansFamily,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: ClinicColors.canvas,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ClinicColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ClinicColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: ClinicColors.primary, width: 1.6),
      ),
      labelStyle: const TextStyle(color: ClinicColors.inkMuted, fontSize: 14),
      hintStyle: const TextStyle(color: ClinicColors.inkSubtle, fontSize: 14),
    ),
  );
}
