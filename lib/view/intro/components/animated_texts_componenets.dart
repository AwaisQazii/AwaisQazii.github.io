import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../res/constants.dart';

class AnimatedImageContainer extends StatefulWidget {
  const AnimatedImageContainer({
    super.key,
    this.height = 110,
    this.width = 110,
  });

  final double? width;
  final double? height;

  @override
  AnimatedImageContainerState createState() => AnimatedImageContainerState();
}

class AnimatedImageContainerState extends State<AnimatedImageContainer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = widget.width ?? 110;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final floatY = math.sin(_controller.value * 2 * math.pi) * 4.0;
        return Transform.translate(
          offset: Offset(0, floatY),
          child: Container(
            height: widget.height ?? 110,
            width: size,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: isDark ? darkColor : lightSurfaceColor,
              border: Border.all(
                color: isDark ? accentPrimary : accentPrimary,
                width: 1.5,
              ),
              boxShadow: [
                BoxShadow(
                  color: accentPrimary.withValues(alpha: isDark ? 0.22 : 0.12),
                  offset: const Offset(0, 6),
                  blurRadius: 20,
                ),
              ],
            ),
            child: Text(
              'OA',
              style: GoogleFonts.spaceGrotesk(
                fontSize: size * 0.36,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
                color: isDark ? accentSecondary : accentPrimary,
              ),
            ),
          ),
        );
      },
    );
  }
}
