import 'package:flutter_portfolio/res/constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

TextStyle monoStyle({
  required Color color,
  double fontSize = 12,
  FontWeight fontWeight = FontWeight.w500,
  double letterSpacing = 0.2,
  double? height,
}) {
  return GoogleFonts.jetBrainsMono(
    color: color,
    fontSize: fontSize,
    fontWeight: fontWeight,
    letterSpacing: letterSpacing,
    height: height,
    fontFeatures: const [FontFeature.tabularFigures()],
  );
}

TextTheme _buildEditorialTextTheme(
  TextTheme base,
  Color ink,
  Color mutedInk,
) {
  final body = GoogleFonts.interTextTheme(base).apply(
    bodyColor: ink,
    displayColor: ink,
  );

  return body.copyWith(
    displayLarge: GoogleFonts.newsreader(
      textStyle: body.displayLarge,
      color: ink,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.9,
      height: 1.08,
    ),
    headlineLarge: GoogleFonts.newsreader(
      textStyle: body.headlineLarge,
      color: ink,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.6,
      height: 1.12,
    ),
    headlineMedium: GoogleFonts.newsreader(
      textStyle: body.headlineMedium,
      color: ink,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.4,
      height: 1.18,
    ),
    headlineSmall: GoogleFonts.newsreader(
      textStyle: body.headlineSmall,
      color: ink,
      fontWeight: FontWeight.w500,
      letterSpacing: -0.2,
      height: 1.25,
    ),
    titleLarge: GoogleFonts.newsreader(
      textStyle: body.titleLarge,
      color: ink,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
      height: 1.25,
    ),
    titleMedium: GoogleFonts.inter(
      textStyle: body.titleMedium,
      color: ink,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.1,
      height: 1.35,
    ),
    titleSmall: GoogleFonts.inter(
      textStyle: body.titleSmall,
      color: ink,
      fontWeight: FontWeight.w600,
      height: 1.35,
    ),
    bodyLarge: GoogleFonts.inter(
      textStyle: body.bodyLarge,
      color: ink,
      height: 1.65,
    ),
    bodyMedium: GoogleFonts.inter(
      textStyle: body.bodyMedium,
      color: mutedInk,
      height: 1.65,
    ),
    bodySmall: GoogleFonts.inter(
      textStyle: body.bodySmall,
      color: mutedInk,
      height: 1.5,
    ),
    labelLarge: GoogleFonts.inter(
      textStyle: body.labelLarge,
      color: ink,
      fontWeight: FontWeight.w600,
    ),
    labelMedium: GoogleFonts.inter(
      textStyle: body.labelMedium,
      color: ink,
      fontWeight: FontWeight.w500,
    ),
  );
}

ThemeData lightTheme(BuildContext context) {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: accentPrimaryLightMode,
      onPrimary: Color(0xFFFAF9F6),
      secondary: accentPrimaryLightMode,
      onSecondary: Color(0xFFFAF9F6),
      surface: primaryColor,
      onSurface: lightTextColor,
      outline: lightBorderColor,
    ),
    scaffoldBackgroundColor: primaryColor,
    dividerColor: lightBorderColor,
    dividerTheme: const DividerThemeData(
      color: lightBorderColor,
      thickness: 1,
      space: 1,
    ),
    focusColor: accentPrimaryLightMode.withValues(alpha: 0.16),
    hoverColor: lightSurfaceColor,
    splashColor: Colors.transparent,
    highlightColor: lightSurfaceColor,
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: accentPrimaryLightMode,
      selectionColor: accentPrimaryLightMode.withValues(alpha: 0.2),
      selectionHandleColor: accentPrimaryLightMode,
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: lightSecondarySurface,
      elevation: 0,
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: primaryColor,
      elevation: 0,
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: lightTextColor,
      contentTextStyle: TextStyle(color: primaryColor),
      behavior: SnackBarBehavior.floating,
    ),
    textTheme: _buildEditorialTextTheme(
      Theme.of(context).textTheme,
      lightTextColor,
      lightMutedTextColor,
    ),
  );
}

ThemeData darkTheme(BuildContext context) {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: accentPrimary,
      onPrimary: Color(0xFF0A0F0D),
      secondary: accentPrimary,
      onSecondary: Color(0xFF0A0F0D),
      surface: bgColor,
      onSurface: darkTextColor,
      outline: darkBorderColor,
    ),
    scaffoldBackgroundColor: bgColor,
    dividerColor: darkBorderColor,
    dividerTheme: const DividerThemeData(
      color: darkBorderColor,
      thickness: 1,
      space: 1,
    ),
    focusColor: accentPrimary.withValues(alpha: 0.2),
    hoverColor: darkColor,
    splashColor: Colors.transparent,
    highlightColor: darkColor,
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: accentPrimary,
      selectionColor: accentPrimary.withValues(alpha: 0.25),
      selectionHandleColor: accentPrimary,
    ),
    dialogTheme: const DialogThemeData(
      backgroundColor: darkColor,
      elevation: 0,
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: bgColor,
      elevation: 0,
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: darkTextColor,
      contentTextStyle: TextStyle(color: bgColor),
      behavior: SnackBarBehavior.floating,
    ),
    textTheme: _buildEditorialTextTheme(
      Theme.of(context).textTheme,
      darkTextColor,
      bodyTextColor,
    ),
  );
}
