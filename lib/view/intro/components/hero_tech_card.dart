import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../res/constants.dart';

class HeroTechCard extends StatefulWidget {
  const HeroTechCard({super.key, this.compact = false});

  final bool compact;

  @override
  State<HeroTechCard> createState() => _HeroTechCardState();
}

class _HeroTechCardState extends State<HeroTechCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  bool _hover = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3600),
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
    final monoBase = GoogleFonts.jetBrainsMono(
      fontSize: widget.compact ? 11.5 : 12.5,
      height: 1.65,
    );

    final keywordColor =
        isDark ? const Color(0xFFA1A1AA) : const Color(0xFF52525B);
    final classColor =
        isDark ? accentSecondary : accentPrimary;
    final stringColor =
        isDark ? const Color(0xFFE4E4E7) : const Color(0xFF09090B);
    final propColor =
        isDark ? const Color(0xFF34D399) : const Color(0xFF047857);
    final punctColor =
        isDark ? const Color(0xFF71717A) : const Color(0xFF71717A);

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;
          final floatY = math.sin(t * 2 * math.pi) * 5.0;
          final cursorVisible = (t * 4).floor().isEven;
          final pulseOpacity = 0.55 + 0.45 * math.sin(t * 2 * math.pi).abs();

          return Transform.translate(
            offset: Offset(0, floatY + (_hover ? -4 : 0)),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              constraints: BoxConstraints(
                maxWidth: widget.compact ? double.infinity : 430,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: isDark ? darkColor : lightSurfaceColor,
                border: Border.all(
                  color: _hover
                      ? accentSecondary.withValues(alpha: 0.7)
                      : (isDark ? darkBorderColor : lightBorderColor),
                  width: _hover ? 1.3 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (isDark ? accentPrimary : Colors.black).withValues(
                      alpha: _hover
                          ? (isDark ? 0.28 : 0.1)
                          : (isDark ? 0.16 : 0.06),
                    ),
                    blurRadius: _hover ? 36 : 24,
                    offset: const Offset(0, 14),
                  ),
                  if (isDark)
                    BoxShadow(
                      color: accentSecondary.withValues(
                        alpha: _hover ? 0.16 : 0.08,
                      ),
                      blurRadius: 28,
                      offset: const Offset(6, -6),
                    ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top window header
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(19),
                      ),
                      color: isDark ? secondaryColor : primaryColor,
                      border: Border(
                        bottom: BorderSide(
                          color: isDark ? darkBorderColor : lightBorderColor,
                        ),
                      ),
                    ),
                    child: Row(
                      children: [
                        _WindowDot(
                            color: (isDark ? darkBorderColor : lightBorderColor)),
                        const SizedBox(width: 6),
                        _WindowDot(
                            color: (isDark ? darkBorderColor : lightBorderColor)),
                        const SizedBox(width: 6),
                        _WindowDot(
                            color: accentSecondary.withValues(alpha: 0.7)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'owais_ahmed.dart',
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                              color:
                                  isDark ? bodyTextColor : lightMutedTextColor,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: const Color(0xFF10B981)
                                .withValues(alpha: isDark ? 0.14 : 0.1),
                            border: Border.all(
                              color: const Color(0xFF10B981)
                                  .withValues(alpha: 0.35),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 7,
                                height: 7,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFF10B981)
                                      .withValues(alpha: pulseOpacity),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Available',
                                style: TextStyle(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: isDark
                                      ? const Color(0xFF34D399)
                                      : const Color(0xFF047857),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Syntax-highlighted Dart profile
                  Padding(
                    padding: EdgeInsets.all(widget.compact ? 16 : 20),
                    child: RichText(
                      text: TextSpan(
                        style: monoBase,
                        children: [
                          TextSpan(
                            text: 'class ',
                            style: TextStyle(color: keywordColor),
                          ),
                          TextSpan(
                            text: 'OwaisAhmed ',
                            style: TextStyle(
                              color: classColor,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          TextSpan(
                            text: '{\n',
                            style: TextStyle(color: punctColor),
                          ),
                          _propLine(
                            'role',
                            "'Senior Flutter Engineer'",
                            keywordColor,
                            propColor,
                            stringColor,
                            punctColor,
                          ),
                          _listLine(
                            'stack',
                            ["'Flutter'", "'Full-Stack'", "'APIs'", "'AI Bots'"],
                            keywordColor,
                            propColor,
                            stringColor,
                            punctColor,
                          ),
                          _listLine(
                            'shipped',
                            [
                              "'NRSP EasyCash'",
                              "'Toyota Rewards'",
                              "'Paish Qadam'",
                              "'MensaPay'",
                            ],
                            keywordColor,
                            propColor,
                            stringColor,
                            punctColor,
                          ),
                          _propLine(
                            'impact',
                            "'5+ Yrs • 10+ Production Apps'",
                            keywordColor,
                            propColor,
                            stringColor,
                            punctColor,
                          ),
                          TextSpan(
                            text: '}',
                            style: TextStyle(color: punctColor),
                          ),
                          TextSpan(
                            text: cursorVisible ? ' ▋' : '  ',
                            style: TextStyle(
                              color: isDark ? accentSecondary : accentPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Bottom stack tags strip
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(19),
                      ),
                      color: isDark
                          ? secondaryColor.withValues(alpha: 0.6)
                          : primaryColor,
                      border: Border(
                        top: BorderSide(
                          color: isDark ? darkBorderColor : lightBorderColor,
                        ),
                      ),
                    ),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _TechPill(label: 'Flutter', isDark: isDark),
                        _TechPill(label: 'Full-Stack', isDark: isDark),
                        _TechPill(label: 'REST APIs', isDark: isDark),
                        _TechPill(label: 'AI Chatbots', isDark: isDark),
                        _TechPill(label: 'FinTech', isDark: isDark),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  TextSpan _propLine(
    String name,
    String value,
    Color keywordColor,
    Color propColor,
    Color stringColor,
    Color punctColor,
  ) {
    return TextSpan(
      children: [
        TextSpan(text: '  final ', style: TextStyle(color: keywordColor)),
        TextSpan(text: name, style: TextStyle(color: propColor)),
        TextSpan(text: ' = ', style: TextStyle(color: punctColor)),
        TextSpan(text: value, style: TextStyle(color: stringColor)),
        TextSpan(text: ';\n', style: TextStyle(color: punctColor)),
      ],
    );
  }

  TextSpan _listLine(
    String name,
    List<String> items,
    Color keywordColor,
    Color propColor,
    Color stringColor,
    Color punctColor,
  ) {
    return TextSpan(
      children: [
        TextSpan(text: '  final ', style: TextStyle(color: keywordColor)),
        TextSpan(text: name, style: TextStyle(color: propColor)),
        TextSpan(text: ' = [', style: TextStyle(color: punctColor)),
        for (int i = 0; i < items.length; i++) ...[
          TextSpan(text: items[i], style: TextStyle(color: stringColor)),
          if (i < items.length - 1)
            TextSpan(text: ', ', style: TextStyle(color: punctColor)),
        ],
        TextSpan(text: '];\n', style: TextStyle(color: punctColor)),
      ],
    );
  }
}

class _WindowDot extends StatelessWidget {
  const _WindowDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 9,
      height: 9,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}

class _TechPill extends StatelessWidget {
  const _TechPill({required this.label, required this.isDark});

  final String label;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: isDark
            ? accentPrimary.withValues(alpha: 0.14)
            : accentPrimary.withValues(alpha: 0.08),
        border: Border.all(
          color: isDark
              ? accentPrimary.withValues(alpha: 0.3)
              : accentPrimary.withValues(alpha: 0.2),
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isDark ? accentSecondary : accentPrimary,
        ),
      ),
    );
  }
}
