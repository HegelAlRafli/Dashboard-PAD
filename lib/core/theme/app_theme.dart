import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// AppColors
/// ─────────────────────────────────────────────────────────────────────────────
/// Semua nilai warna di bawah ini dikonversi secara akurat dari desain sistem
/// CSS menggunakan formula OKLCH → linear-sRGB → gamma-sRGB.
///
/// Warna HEX langsung diambil dari CSS; warna OKLCH dikonversi via skrip.
abstract final class AppColors {
  // ── Light ─────────────────────────────────────────────────────────────────
  static const Color backgroundLight      = Color(0xFFFFFFFF);
  static const Color foregroundLight      = Color(0xFF0A0A0A); // oklch(0.145 0 0)
  static const Color cardLight            = Color(0xFFFFFFFF);
  static const Color cardForegroundLight  = Color(0xFF0A0A0A);
  static const Color popoverLight         = Color(0xFFFFFFFF); // oklch(1 0 0)
  static const Color popoverFgLight       = Color(0xFF0A0A0A);
  static const Color primaryLight         = Color(0xFF030213);
  static const Color primaryFgLight       = Color(0xFFFFFFFF); // oklch(1 0 0)
  static const Color secondaryLight       = Color(0xFFECEEF2); // oklch(0.95 0.0058 264.53)
  static const Color secondaryFgLight     = Color(0xFF030213);
  static const Color mutedLight           = Color(0xFFECECF0);
  static const Color mutedFgLight         = Color(0xFF717182);
  static const Color accentLight          = Color(0xFFE9EBEF);
  static const Color accentFgLight        = Color(0xFF030213);
  static const Color destructiveLight     = Color(0xFFD4183D);
  static const Color destructiveFgLight   = Color(0xFFFFFFFF);
  static const Color borderLight          = Color(0x1A000000); // rgba(0,0,0,0.1)
  static const Color inputBgLight         = Color(0xFFF3F3F5);
  static const Color ringLight            = Color(0xFFA1A1A1); // oklch(0.708 0 0)
  static const Color sidebarLight         = Color(0xFFFAFAFA); // oklch(0.985 0 0)
  static const Color sidebarFgLight       = Color(0xFF0A0A0A);
  static const Color sidebarPrimaryLight  = Color(0xFF030213);
  static const Color sidebarPrimaryFgLight= Color(0xFFFAFAFA);
  static const Color sidebarAccentLight   = Color(0xFFF5F5F5); // oklch(0.97 0 0)
  static const Color sidebarAccentFgLight = Color(0xFF171717); // oklch(0.205 0 0)
  static const Color sidebarBorderLight   = Color(0xFFE5E5E5); // oklch(0.922 0 0)
  static const Color sidebarRingLight     = Color(0xFFA1A1A1);

  // ── Light Charts ──────────────────────────────────────────────────────────
  static const Color chart1Light = Color(0xFFF54900); // oklch(0.646 0.222 41.116)
  static const Color chart2Light = Color(0xFF009689); // oklch(0.6 0.118 184.704)
  static const Color chart3Light = Color(0xFF104E64); // oklch(0.398 0.07 227.392)
  static const Color chart4Light = Color(0xFFFFB900); // oklch(0.828 0.189 84.429)
  static const Color chart5Light = Color(0xFFFE9A00); // oklch(0.769 0.188 70.08)

  // ── Dark ──────────────────────────────────────────────────────────────────
  static const Color backgroundDark      = Color(0xFF0A0A0A); // oklch(0.145 0 0)
  static const Color foregroundDark      = Color(0xFFFAFAFA); // oklch(0.985 0 0)
  static const Color cardDark            = Color(0xFF0A0A0A);
  static const Color cardForegroundDark  = Color(0xFFFAFAFA);
  static const Color popoverDark         = Color(0xFF0A0A0A);
  static const Color popoverFgDark       = Color(0xFFFAFAFA);
  static const Color primaryDark         = Color(0xFFFAFAFA); // oklch(0.985 0 0)
  static const Color primaryFgDark       = Color(0xFF262626); // oklch(0.205→ actually 0.269)
  static const Color secondaryDark       = Color(0xFF262626); // oklch(0.269 0 0)
  static const Color secondaryFgDark     = Color(0xFFFAFAFA);
  static const Color mutedDark           = Color(0xFF262626);
  static const Color mutedFgDark         = Color(0xFFA1A1A1); // oklch(0.708 0 0)
  static const Color accentDark          = Color(0xFF262626);
  static const Color accentFgDark        = Color(0xFFFAFAFA);
  static const Color destructiveDark     = Color(0xFF82181A); // oklch(0.396 0.141 25.723)
  static const Color destructiveFgDark   = Color(0xFFFB2C36); // oklch(0.637 0.237 25.331)
  static const Color borderDark          = Color(0xFF262626);
  static const Color inputDark           = Color(0xFF262626);
  static const Color ringDark            = Color(0xFF525252); // oklch(0.439 0 0)
  static const Color sidebarDark         = Color(0xFF171717); // oklch(0.205 0 0)
  static const Color sidebarFgDark       = Color(0xFFFAFAFA);
  static const Color sidebarPrimaryDark  = Color(0xFF1447E6); // oklch(0.488 0.243 264.376)
  static const Color sidebarPrimaryFgDark= Color(0xFFFAFAFA);
  static const Color sidebarAccentDark   = Color(0xFF262626);
  static const Color sidebarAccentFgDark = Color(0xFFFAFAFA);
  static const Color sidebarBorderDark   = Color(0xFF262626);
  static const Color sidebarRingDark     = Color(0xFF525252);

  // ── Dark Charts ───────────────────────────────────────────────────────────
  static const Color chart1Dark = Color(0xFF1447E6); // oklch(0.488 0.243 264.376)
  static const Color chart2Dark = Color(0xFF00BC7D); // oklch(0.696 0.17 162.48)
  static const Color chart3Dark = Color(0xFFFE9A00); // oklch(0.769 0.188 70.08)
  static const Color chart4Dark = Color(0xFFAD46FF); // oklch(0.627 0.265 303.9)
  static const Color chart5Dark = Color(0xFFFF2056); // oklch(0.645 0.246 16.439)

  // ── Radius ────────────────────────────────────────────────────────────────
  // --radius: 0.625rem → 10px (base 16px)
  static const double radiusSm = 6.0;  // calc(radius - 4px)
  static const double radiusMd = 8.0;  // calc(radius - 2px)
  static const double radiusLg = 10.0; // radius
  static const double radiusXl = 14.0; // calc(radius + 4px)
}

/// AppTheme
/// ─────────────────────────────────────────────────────────────────────────────
abstract final class AppTheme {
  // ── Text Theme (Inter) ────────────────────────────────────────────────────
  static TextTheme _buildTextTheme(Color foreground) {
    // Ukuran dari variabel CSS Tailwind:
    // text-sm=14, text-base=16, text-lg=18, text-xl=20, text-2xl=24
    final base = GoogleFonts.interTextTheme().copyWith(
      displayLarge   : GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      displayMedium  : GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      displaySmall   : GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      headlineLarge  : GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      headlineMedium : GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      headlineSmall  : GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      titleLarge     : GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      titleMedium    : GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      titleSmall     : GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      bodyLarge      : GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, color: foreground, height: 1.5),
      bodyMedium     : GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w400, color: foreground, height: 1.5),
      bodySmall      : GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w400, color: foreground, height: 1.5),
      labelLarge     : GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      labelMedium    : GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
      labelSmall     : GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: foreground, height: 1.5),
    );
    return base;
  }

  // ── Light Theme ───────────────────────────────────────────────────────────
  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness           : Brightness.light,
      // primary → --primary / --primary-foreground
      primary              : AppColors.primaryLight,
      onPrimary            : AppColors.primaryFgLight,
      // primaryContainer → --secondary / --secondary-foreground
      primaryContainer     : AppColors.secondaryLight,
      onPrimaryContainer   : AppColors.secondaryFgLight,
      // secondary → --accent / --accent-foreground
      secondary            : AppColors.accentLight,
      onSecondary          : AppColors.accentFgLight,
      // secondaryContainer → --muted / --muted-foreground
      secondaryContainer   : AppColors.mutedLight,
      onSecondaryContainer : AppColors.mutedFgLight,
      // tertiary → chart-1 (orange accent)
      tertiary             : AppColors.chart1Light,
      onTertiary           : AppColors.primaryFgLight,
      // error → --destructive / --destructive-foreground
      error                : AppColors.destructiveLight,
      onError              : AppColors.destructiveFgLight,
      // surface → --card / --card-foreground
      surface              : AppColors.cardLight,
      onSurface            : AppColors.cardForegroundLight,
      // surfaceContainerHighest → --popover
      surfaceContainerHighest: AppColors.popoverLight,
      onSurfaceVariant     : AppColors.mutedFgLight,
      // outline → --border
      outline              : AppColors.borderLight,
      outlineVariant       : AppColors.sidebarBorderLight,
      // scrim & shadow
      scrim                : AppColors.foregroundLight,
      shadow               : AppColors.foregroundLight,
      // inverseSurface → --foreground
      inverseSurface       : AppColors.foregroundLight,
      onInverseSurface     : AppColors.backgroundLight,
      inversePrimary       : AppColors.primaryFgLight,
    );

    return ThemeData(
      useMaterial3 : true,
      colorScheme  : colorScheme,
      textTheme    : _buildTextTheme(AppColors.foregroundLight),
      scaffoldBackgroundColor: AppColors.backgroundLight,
      cardColor    : AppColors.cardLight,
      dividerColor : AppColors.borderLight,
      inputDecorationTheme: InputDecorationTheme(
        fillColor : AppColors.inputBgLight,
        filled    : true,
        border    : OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusMd),
          borderSide  : const BorderSide(color: AppColors.borderLight),
        ),
      ),
      cardTheme: CardThemeData(
        color : AppColors.cardLight,
        shape : RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusLg),
        ),
        elevation: 0,
      ),
    );
  }

  // ── Dark Theme ────────────────────────────────────────────────────────────
  static ThemeData dark() {
    const colorScheme = ColorScheme(
      brightness           : Brightness.dark,
      primary              : AppColors.primaryDark,
      onPrimary            : AppColors.primaryFgDark,
      primaryContainer     : AppColors.secondaryDark,
      onPrimaryContainer   : AppColors.secondaryFgDark,
      secondary            : AppColors.accentDark,
      onSecondary          : AppColors.accentFgDark,
      secondaryContainer   : AppColors.mutedDark,
      onSecondaryContainer : AppColors.mutedFgDark,
      tertiary             : AppColors.chart1Dark,
      onTertiary           : AppColors.foregroundDark,
      error                : AppColors.destructiveDark,
      onError              : AppColors.destructiveFgDark,
      surface              : AppColors.cardDark,
      onSurface            : AppColors.cardForegroundDark,
      surfaceContainerHighest: AppColors.popoverDark,
      onSurfaceVariant     : AppColors.mutedFgDark,
      outline              : AppColors.borderDark,
      outlineVariant       : AppColors.sidebarBorderDark,
      scrim                : AppColors.backgroundDark,
      shadow               : AppColors.backgroundDark,
      inverseSurface       : AppColors.foregroundDark,
      onInverseSurface     : AppColors.backgroundDark,
      inversePrimary       : AppColors.primaryFgDark,
    );

    return ThemeData(
      useMaterial3 : true,
      colorScheme  : colorScheme,
      textTheme    : _buildTextTheme(AppColors.foregroundDark),
      scaffoldBackgroundColor: AppColors.backgroundDark,
      cardColor    : AppColors.cardDark,
      dividerColor : AppColors.borderDark,
      inputDecorationTheme: InputDecorationTheme(
        fillColor : AppColors.inputDark,
        filled    : true,
        border    : OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusMd),
          borderSide  : const BorderSide(color: AppColors.borderDark),
        ),
      ),
      cardTheme: CardThemeData(
        color : AppColors.cardDark,
        shape : RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusLg),
        ),
        elevation: 0,
      ),
    );
  }
}
