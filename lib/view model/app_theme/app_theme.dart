import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:google_fonts/google_fonts.dart';

TextTheme _buildTechTextTheme(TextTheme base, Color primary, Color muted) {
  final bodyTheme = GoogleFonts.interTextTheme(base).apply(
    bodyColor: primary,
    displayColor: primary,
  );
  return bodyTheme.copyWith(
    displayLarge: GoogleFonts.spaceGrotesk(
      textStyle: bodyTheme.displayLarge,
      color: primary,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.8,
    ),
    headlineLarge: GoogleFonts.spaceGrotesk(
      textStyle: bodyTheme.headlineLarge,
      color: primary,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.6,
    ),
    headlineMedium: GoogleFonts.spaceGrotesk(
      textStyle: bodyTheme.headlineMedium,
      color: primary,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
    ),
    headlineSmall: GoogleFonts.spaceGrotesk(
      textStyle: bodyTheme.headlineSmall,
      color: primary,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.2,
    ),
    titleLarge: GoogleFonts.spaceGrotesk(
      textStyle: bodyTheme.titleLarge,
      color: primary,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: GoogleFonts.spaceGrotesk(
      textStyle: bodyTheme.titleMedium,
      color: primary,
      fontWeight: FontWeight.w700,
    ),
    titleSmall: GoogleFonts.spaceGrotesk(
      textStyle: bodyTheme.titleSmall,
      color: primary,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: GoogleFonts.inter(
      textStyle: bodyTheme.bodyLarge,
      color: primary,
    ),
    bodyMedium: GoogleFonts.inter(
      textStyle: bodyTheme.bodyMedium,
      color: primary,
    ),
    bodySmall: GoogleFonts.inter(
      textStyle: bodyTheme.bodySmall,
      color: muted,
    ),
    labelLarge: GoogleFonts.inter(
      textStyle: bodyTheme.labelLarge,
      color: primary,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: GoogleFonts.inter(
      textStyle: bodyTheme.labelMedium,
      color: primary,
      fontWeight: FontWeight.w600,
      letterSpacing: 0.2,
    ),
  );
}

ThemeData lightTheme(BuildContext context) {
  return ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: accentPrimaryLightMode,
      brightness: Brightness.light,
      primary: accentPrimaryLightMode,
      secondary: accentPrimary,
      surface: lightSurfaceColor,
    ),
    scaffoldBackgroundColor: primaryColor,
    dividerColor: lightBorderColor,
    useMaterial3: true,
    textTheme: _buildTechTextTheme(
      Theme.of(context).textTheme,
      lightTextColor,
      lightMutedTextColor,
    ),
  );
}

ThemeData darkTheme(BuildContext context) {
  return ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: accentPrimary,
      brightness: Brightness.dark,
      primary: accentPrimary,
      secondary: accentSecondary,
      surface: darkColor,
    ),
    scaffoldBackgroundColor: bgColor,
    dividerColor: darkBorderColor,
    useMaterial3: true,
    textTheme: _buildTechTextTheme(
      Theme.of(context).textTheme,
      darkTextColor,
      bodyTextColor,
    ),
  );
}
