import 'package:material_ui/material_ui.dart';

// 60 / 30 / 10 Midnight Navy + Dark Steel + Crisp Emerald Theme
// Light Mode (Clean Cool-Slate Precision Counterpart)
const primaryColor = Color(0xFFF4F7FB); // 60% Cool Mist Background
const lightSurfaceColor = Color(0xFFFFFFFF); // 30% Pure Ice White Cards
const lightSecondarySurface = Color(0xFFEDF2F7); // Elevated Light Surface
const lightBorderColor = Color(0xFFDCE4EE); // Crisp Cool Slate Hairline
const lightTextColor = Color(0xFF0B111E); // Midnight Navy Headings
const lightMutedTextColor = Color(0xFF475569); // Cool Slate Body

// Dark Mode (Exact Reference Palette)
const bgColor = Color(0xFF0B111E); // 60% Midnight Navy
const darkColor = Color(0xFF131C31); // 30% Dark Steel Surface & Cards
const secondaryColor = Color(0xFF1A2540); // Elevated Steel Hover Surface
const darkBorderColor = Color(0xFF1E2B45); // Steel Hairline Border
const darkTextColor = Color(0xFFF1F5F9); // Ice White Headings
const bodyTextColor = Color(0xFF94A3B8); // Slate Gray Body Text

// 10% Accent — Crisp Emerald
const accentPrimary = Color(0xFF10B981); // Crisp Emerald (#10B981)
const accentPrimaryLightMode = Color(0xFF059669); // Emerald-600 for light-mode contrast
const accentSecondary = Color(0xFF10B981); // Crisp Emerald (#10B981)
const accentTertiary = Color(0xFF64748B); // Muted Steel
const accentBlue = Color(0xFF10B981); // Unified Crisp Emerald

const accentGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [accentPrimary, accentSecondary],
);

const buttonGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [accentPrimary, accentPrimary],
);

const headingGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [accentSecondary, accentSecondary],
);

const defaultPadding = 20.0;
