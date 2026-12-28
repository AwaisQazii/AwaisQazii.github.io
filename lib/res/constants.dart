import 'package:material_ui/material_ui.dart';

// Human-Crafted Editorial Palette (Warm Paper Light / Deep Charcoal Dark)
// Light Mode — Warm Paper
const primaryColor = Color(0xFFFAF9F6);
const lightSurfaceColor = Color(0xFFF3F1EC);
const lightSecondarySurface = Color(0xFFFFFFFF);
const lightBorderColor = Color(0xFFE4E2DC);
const lightTextColor = Color(0xFF18181B);
const lightMutedTextColor = Color(0xFF52525B);
const lightTertiaryTextColor = Color(0xFF71717A);

// Dark Mode — Deep Charcoal
const bgColor = Color(0xFF111214);
const darkColor = Color(0xFF18191C);
const secondaryColor = Color(0xFF1E2024);
const darkBorderColor = Color(0xFF27272A);
const darkTextColor = Color(0xFFF4F4F5);
const bodyTextColor = Color(0xFFA1A1AA);
const darkTertiaryTextColor = Color(0xFF71717A);

// Single Intentional Accent — Restrained Emerald
const accentPrimary = Color(0xFF10B981);
const accentPrimaryLightMode = Color(0xFF047857);

// Minimal aliases kept for any legacy references
const accentSecondary = accentPrimary;
const accentTertiary = darkTertiaryTextColor;
const accentBlue = accentPrimary;

// Editorial Spacing Scale & Reading Measure
const spaceXs = 8.0;
const spaceSm = 16.0;
const spaceMd = 24.0;
const spaceLg = 48.0;
const spaceXl = 80.0;
const contentMaxWidth = 960.0;
const mobileBreakpoint = 700.0;
const defaultPadding = 24.0;

// Shared Motion Helper (respects reduced motion, always <= 200ms)
Duration motionDuration(BuildContext context, [int ms = 160]) {
  return MediaQuery.disableAnimationsOf(context)
      ? Duration.zero
      : Duration(milliseconds: ms);
}
