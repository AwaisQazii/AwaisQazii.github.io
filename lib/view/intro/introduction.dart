import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class Introduction extends StatelessWidget {
  const Introduction({super.key});

  static const String _cvUrl =
      'https://drive.google.com/file/d/1medcUpX_6joC4Mq4PaSTD-doIsPo_6U3/view?usp=drivesdk';
  static const String _githubUrl = 'https://github.com/AwaisQazii';
  static const String _linkedinUrl = 'https://www.linkedin.com/in/awais-qazii';
  static const String _emailUrl =
      'mailto:awaisqazi6391@gmail.com?subject=Business%20Inquiry%20%E2%80%94%20Software%20Engineering%20%26%20Consulting';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    return Padding(
      padding: EdgeInsets.only(
        top: isMobile ? 44 : 80,
        bottom: isMobile ? 48 : 64,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quiet monospace status eyebrow
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent,
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  'AVAILABLE FOR SELECT ENGAGEMENTS · KARACHI, PK',
                  style: monoStyle(
                    color: muted,
                    fontSize: 11.5,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: spaceMd),

          // Editorial display heading
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: Text(
              'Owais Ahmed — Senior Flutter & Full-Stack Engineer.',
              style: Theme.of(context).textTheme.displayLarge!.copyWith(
                    fontSize: isMobile ? 34 : 52,
                    color: ink,
                    height: 1.1,
                    letterSpacing: isMobile ? -0.6 : -1.0,
                  ),
            ),
          ),
          const SizedBox(height: spaceMd),

          // Grounded first-person engineering summary (no AI buzzwords)
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 660),
            child: Text(
              'I build and ship production FinTech, loyalty, and enterprise apps in Flutter and React Native—from on-site requirement sessions and custom backend APIs to SBP-compliant security hardening and App Store / Google Play releases.',
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    fontSize: isMobile ? 15.5 : 17,
                    color: muted,
                    height: 1.65,
                  ),
            ),
          ),
          const SizedBox(height: 32),

          // Primary + secondary actions
          Wrap(
            spacing: 24,
            runSpacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _InkButton(
                label: 'Download CV',
                icon: Icons.arrow_outward_rounded,
                onTap: () => launchUrl(Uri.parse(_cvUrl)),
              ),
              _TextLink(
                label: 'Selected work ↓',
                emphasize: true,
                onTap: () => scrollToSection(PortfolioSection.projects),
              ),
            ],
          ),
          const SizedBox(height: spaceMd),

          // Quiet inline profile links
          Wrap(
            spacing: 12,
            runSpacing: 8,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _TextLink(
                label: 'GitHub',
                onTap: () => launchUrl(Uri.parse(_githubUrl)),
              ),
              Text('·', style: monoStyle(color: muted, fontSize: 12)),
              _TextLink(
                label: 'LinkedIn',
                onTap: () => launchUrl(Uri.parse(_linkedinUrl)),
              ),
              Text('·', style: monoStyle(color: muted, fontSize: 12)),
              _TextLink(
                label: 'Email',
                onTap: () => launchUrl(Uri.parse(_emailUrl)),
              ),
            ],
          ),
          const SizedBox(height: spaceLg),

          // Hairline-bounded proof strip (replaces boxed stats card)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 22),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(color: borderColor, width: 1),
                bottom: BorderSide(color: borderColor, width: 1),
              ),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final stacked = constraints.maxWidth < 600;
                const items = [
                  _ProofMetric(
                    value: '5+ years',
                    caption: 'Production mobile & web engineering',
                  ),
                  _ProofMetric(
                    value: '10+ apps',
                    caption: 'Shipped to Google Play & App Store',
                  ),
                  _ProofMetric(
                    value: 'Enterprise',
                    // caption: 'Upaisa, LOLC, K-Electric, Toyota, NRSP',
                    caption: 'K-Electric, Toyota, NRSP, MensaPay',
                  ),
                ];

                if (stacked) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      for (int i = 0; i < items.length; i++) ...[
                        items[i],
                        if (i < items.length - 1) const SizedBox(height: 16),
                      ],
                    ],
                  );
                }

                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (int i = 0; i < items.length; i++) ...[
                      Expanded(child: items[i]),
                      if (i < items.length - 1) const SizedBox(width: 24),
                    ],
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ProofMetric extends StatelessWidget {
  const _ProofMetric({required this.value, required this.caption});

  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value,
          style: monoStyle(
            color: ink,
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: -0.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          caption,
          style: Theme.of(context).textTheme.bodySmall!.copyWith(
                color: muted,
                fontSize: 13,
              ),
        ),
      ],
    );
  }
}

class _InkButton extends StatefulWidget {
  const _InkButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  State<_InkButton> createState() => _InkButtonState();
}

class _InkButtonState extends State<_InkButton> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;
    final bg = _hovered
        ? accent
        : (isDark ? darkTextColor : lightTextColor);
    final fg = _hovered
        ? (isDark ? const Color(0xFF0A0F0D) : const Color(0xFFFAF9F6))
        : (isDark ? bgColor : primaryColor);

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowHoverHighlight: (v) => setState(() => _hovered = v),
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => widget.onTap(),
        ),
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: _focused ? accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: AnimatedContainer(
            duration: motionDuration(context, 160),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(6),
              color: bg,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  widget.label,
                  style: Theme.of(context).textTheme.labelLarge!.copyWith(
                        color: fg,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                const SizedBox(width: 8),
                Icon(widget.icon, size: 15, color: fg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TextLink extends StatefulWidget {
  const _TextLink({
    required this.label,
    required this.onTap,
    this.emphasize = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool emphasize;

  @override
  State<_TextLink> createState() => _TextLinkState();
}

class _TextLinkState extends State<_TextLink> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowHoverHighlight: (v) => setState(() => _hovered = v),
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => widget.onTap(),
        ),
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            border: Border.all(
              color: _focused ? accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Text(
            widget.label,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  fontSize: widget.emphasize ? 14 : 13,
                  fontWeight:
                      widget.emphasize ? FontWeight.w600 : FontWeight.w500,
                  color: _hovered
                      ? accent
                      : (widget.emphasize ? ink : muted),
                  decoration: _hovered
                      ? TextDecoration.underline
                      : TextDecoration.none,
                  decorationColor: accent,
                ),
          ),
        ),
      ),
    );
  }
}
