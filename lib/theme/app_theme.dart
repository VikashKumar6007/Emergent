import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();
  static const Color primary = Color(0xFF114349);
  static const Color primaryContainer = Color(0xFF2D5A61);
  static const Color primaryDark = Color(0xFF001F24);

  static const Color primaryTint = Color(0xFFA1CED6);
  static const Color secondary = Color(0xFFE4C451);
  static const Color secondaryDark = Color(0xFF715C00);
  static const Color secondaryContainer = Color(0xFFFFDD67);
  static const Color accent = Color(0xFFEE964B);  /// Deeper accent orange, for pressed/active states.
  static const Color accentDark = Color(0xFF814300);

  // ---------------------------------------------------------------------
  // Surface & background colors
  // ---------------------------------------------------------------------

  static const Color background = Color(0xFFFBF9F5);
  static const Color surface = Color(0xFFFBF9F5);
  static const Color surfaceContainer = Color(0xFFEFEEEA);
  static const Color surfaceContainerLow = Color(0xFFF5F3EF);
  static const Color surfaceContainerHigh = Color(0xFFEAE8E4);
  static const Color surfaceContainerHighest = Color(0xFFE4E2DE);
  static const Color surfaceDim = Color(0xFFDBDAD6);
  static const Color surfaceBright = Color(0xFFFBF9F5);

  // Dark-mode surfaces
  static const Color backgroundDark = Color(0xFF001F24);
  static const Color surfaceDark = Color(0xFF1B1C1A);
  static const Color inverseSurface = Color(0xFF30312E);

  // ---------------------------------------------------------------------
  // Text colors
  // ---------------------------------------------------------------------

  static const Color onSurface = Color(0xFF1B1C1A);
  static const Color onSurfaceVariant = Color(0xFF404849);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color textMuted = Color(0xFF71787A); // outline

  // ---------------------------------------------------------------------
  // Utility / semantic colors
  // ---------------------------------------------------------------------

  static const Color outline = Color(0xFF71787A);
  static const Color outlineVariant = Color(0xFFC0C8C9);
  static const Color outlineLight = Color(0xFFE4E2DE);
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color success = Color(0xFF2E7D32);

  // ---------------------------------------------------------------------
  // Gradient (matches splash screen radial background)
  // ---------------------------------------------------------------------

  static const RadialGradient splashGradient = RadialGradient(
    center: Alignment.center,
    radius: 1.0,
    colors: [
      Color(0xFF1F4D54), // center
      Color(0xFF114349), // mid
      Color(0xFF001F24), // edge
    ],
    stops: [0.0, 0.4, 1.0],
  );

  // ---------------------------------------------------------------------
  // Text styles
  // ---------------------------------------------------------------------

  static TextStyle get headlineXl => GoogleFonts.literata(
        fontSize: 48,
        height: 56 / 48,
        letterSpacing: -0.02 * 48,
        fontWeight: FontWeight.w700,
        color: secondary,
      );

  static TextStyle get headlineLg => GoogleFonts.literata(
        fontSize: 32,
        height: 40 / 32,
        fontWeight: FontWeight.w600,
        color: onSurface,
      );

  static TextStyle get bodyLg => GoogleFonts.beVietnamPro(
        fontSize: 20,
        height: 32 / 20,
        fontWeight: FontWeight.w400,
        color: onSurface,
      );

  static TextStyle get bodyMd => GoogleFonts.beVietnamPro(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
        color: onSurface,
      );

  static TextStyle get labelCaps => GoogleFonts.plusJakartaSans(
        fontSize: 12,
        height: 16 / 12,
        letterSpacing: 0.08 * 12,
        fontWeight: FontWeight.w700,
        color: textMuted,
      );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.light(
        primary: primary,
        onPrimary: onPrimary,
        primaryContainer: primaryContainer,
        secondary: secondary,
        onSecondary: onSecondary,
        secondaryContainer: secondaryContainer,
        tertiary: accent,
        onTertiary: onTertiary,
        surface: surface,
        onSurface: onSurface,
        error: error,
        errorContainer: errorContainer,
        outline: outline,
        outlineVariant: outlineVariant,
      ),
      textTheme: TextTheme(
        headlineLarge: headlineXl,
        headlineMedium: headlineLg,
        bodyLarge: bodyLg,
        bodyMedium: bodyMd,
        labelSmall: labelCaps,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: onSurface,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: headlineLg.copyWith(fontSize: 20),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
          textStyle: bodyMd.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: primaryTint,
        onPrimary: Color(0xFF001F24),
        primaryContainer: primaryContainer,
        secondary: Color(0xFFE4C451),
        onSecondary: Color(0xFF231B00),
        secondaryContainer: Color(0xFF554500),
        tertiary: Color(0xFFFFB77F),
        onTertiary: Color(0xFF2F1500),
        surface: surfaceDark,
        onSurface: Color(0xFFF2F0ED),
        error: Color(0xFFFFB4AB),
        errorContainer: Color(0xFF93000A),
        outline: outlineVariant,
      ),
      textTheme: TextTheme(
        headlineLarge: headlineXl,
        headlineMedium: headlineLg.copyWith(color: const Color(0xFFF2F0ED)),
        bodyLarge: bodyLg.copyWith(color: const Color(0xFFF2F0ED)),
        bodyMedium: bodyMd.copyWith(color: const Color(0xFFF2F0ED)),
        labelSmall: labelCaps.copyWith(color: primaryTint),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: backgroundDark,
        foregroundColor: const Color(0xFFF2F0ED),
        elevation: 0,
        centerTitle: true,
        titleTextStyle: headlineLg.copyWith(fontSize: 20, color: const Color(0xFFF2F0ED)),
      ),
    );
  }
}