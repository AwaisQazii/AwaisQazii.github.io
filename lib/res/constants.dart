import 'package:flutter/material.dart';

// Executive Monochrome Zinc + Emerald Tech Palette (No Blue / No Gradients)
const primaryColor = Color(0xFFFAFAFA);
const lightSurfaceColor = Color(0xFFFFFFFF);
const lightBorderColor = Color(0xFFE4E4E7);
const lightTextColor = Color(0xFF09090B);
const lightMutedTextColor = Color(0xFF52525B);

const bgColor = Color(0xFF09090B);
const darkColor = Color(0xFF111114);
const secondaryColor = Color(0xFF18181B);
const darkBorderColor = Color(0xFF27272A);
const darkTextColor = Color(0xFFFAFAFA);
const bodyTextColor = Color(0xFFA1A1AA);

// Refined Executive Emerald & Warm Neutral Accents
const accentPrimary = Color(0xFF059669); // Emerald-600 (high contrast with white text)
const accentSecondary = Color(0xFF10B981); // Emerald-500 (crisp on dark surfaces)
const accentTertiary = Color(0xFF71717A); // Zinc-500 neutral accent
const accentBlue = Color(0xFF10B981); // Kept symbol name, mapped to Emerald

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
