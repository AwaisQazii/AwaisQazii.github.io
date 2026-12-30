import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

// Warm craft-paper palette for Zip — Number Path Puzzle
const Color zipBackground = Color(0xFFFAF8F5);
const Color zipTray = Color(0xFFE2DDD3);
const Color zipTrayBorder = Color(0xFFD2CBC0);
const Color zipCellIdle = Color(0xFFF4F1EA);
const Color zipCellBorder = Color(0xFFE5DFD4);
const Color zipCellVisited = Color(0xFFD1E5E0);
const Color zipPathColor = Color(0xFF235D52);
const Color zipStartNode = Color(0xFFD97724);
const Color zipNodeCream = Color(0xFFF4ECE1);
const Color zipNodeBorder = Color(0xFFC8BEB0);
const Color zipWallColor = Color(0xFF4A4642);
const Color zipInk = Color(0xFF262422);
const Color zipMuted = Color(0xFF6B655E);
const Color zipHintColor = Color(0xFFD97724);
const Color zipSurface = Color(0xFFFFFFFF);

TextStyle zipSans({
  double fontSize = 14,
  FontWeight fontWeight = FontWeight.w500,
  Color color = zipInk,
  double? height,
  double? letterSpacing,
  bool tabular = false,
}) {
  return GoogleFonts.plusJakartaSans(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
    fontFeatures: tabular ? const [FontFeature.tabularFigures()] : null,
  );
}

String formatZipDuration(int totalSeconds) {
  final clamped = totalSeconds < 0 ? 0 : totalSeconds;
  final minutes = clamped ~/ 60;
  final seconds = clamped % 60;
  final m = minutes.toString().padLeft(2, '0');
  final s = seconds.toString().padLeft(2, '0');
  return '$m:$s';
}
