import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  AppColors._();

  static const bg = Color(0xFF0A0D0D);
  static const surface = Color(0xFF121615);
  static const surface2 = Color(0xFF171C1B);
  static const ivory = Color(0xFFECE8DC);
  static const muted = Color(0xFF8C9490);
  static const accent = Color(0xFF4FD8AE);
  static const accentDeep = Color(0xFF173B32);
  static const border = Color(0x1AECE8DC); // ~10% opacity ivory
}

class AppText {
  AppText._();

  static TextStyle get display => GoogleFonts.spaceGrotesk(
        fontWeight: FontWeight.w700,
        color: AppColors.ivory,
        letterSpacing: -0.01,
        height: 1.08,
      );

  static TextStyle get displayMedium => GoogleFonts.spaceGrotesk(
        fontWeight: FontWeight.w500,
        color: AppColors.ivory,
      );

  static TextStyle get body => GoogleFonts.inter(
        fontWeight: FontWeight.w400,
        color: AppColors.muted,
        height: 1.6,
      );

  static TextStyle get bodyStrong => GoogleFonts.inter(
        fontWeight: FontWeight.w500,
        color: AppColors.ivory,
      );

  static TextStyle get mono => GoogleFonts.ibmPlexMono(
        fontWeight: FontWeight.w400,
        color: AppColors.muted,
        letterSpacing: 0.08,
      );

  static TextStyle get monoAccent => mono.copyWith(color: AppColors.accent);
}

class AppTheme {
  AppTheme._();

  static ThemeData get dark => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.bg,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.accent,
          surface: AppColors.surface,
          onSurface: AppColors.ivory,
        ),
        textTheme: TextTheme(
          displayLarge: AppText.display,
          displayMedium: AppText.displayMedium,
          bodyLarge: AppText.body,
          bodyMedium: AppText.bodyStrong,
          labelSmall: AppText.mono,
        ),
      );
}
