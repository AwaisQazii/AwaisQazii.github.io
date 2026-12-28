import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';
import 'package:material_ui/material_ui.dart';

class _ServiceItem {
  final String number;
  final String title;
  final String description;
  final String deliverables;

  const _ServiceItem({
    required this.number,
    required this.title,
    required this.description,
    required this.deliverables,
  });
}

const List<_ServiceItem> _services = [
  _ServiceItem(
    number: '01',
    title: 'End-to-End Mobile & Web MVPs',
    description:
        'Go from scoping workshops to a shipped Android, iOS, and Web build from a single Flutter codebase.',
    deliverables: 'Scoping & SOW · UI implementation · Launch',
  ),
  _ServiceItem(
    number: '02',
    title: 'Full-Stack & Custom APIs',
    description:
        'Backend REST APIs, database schema design, authentication, payment gateways, and third-party SDK wiring.',
    deliverables: 'REST APIs · Databases · Payment & OTP flows',
  ),
  _ServiceItem(
    number: '03',
    title: 'AI Chatbots & Assistants',
    description:
        'LLM-powered chat interfaces and knowledge-base assistants embedded directly inside mobile or web products.',
    deliverables: 'Custom chat UI · API integration · Support flows',
  ),
  _ServiceItem(
    number: '04',
    title: 'Store Releases & Compliance',
    description:
        'Complete release handling including signing, Shorebird OTA patches, Fastlane pipelines, and VAPT readiness.',
    deliverables: 'Google Play · App Store · Post-launch updates',
  ),
];

class ServicesView extends StatefulWidget {
  const ServicesView({super.key});

  @override
  State<ServicesView> createState() => _ServicesViewState();
}

class _ServicesViewState extends State<ServicesView> {
  bool _ctaHover = false;
  bool _ctaFocused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '03 / HOW I WORK',
          style: monoStyle(color: muted, fontSize: 11.5, letterSpacing: 0.7),
        ),
        const SizedBox(height: spaceXs),
        Text(
          'Where I can\nhelp most',
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: ink,
                fontSize: isMobile ? 28 : 34,
              ),
        ),
        const SizedBox(height: spaceSm),
        Text(
          'Available for freelance builds, consulting, and technical leadership on production mobile products.',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: muted,
                fontSize: 14,
                height: 1.6,
              ),
        ),
        const SizedBox(height: spaceMd),
        FocusableActionDetector(
          mouseCursor: SystemMouseCursors.click,
          onShowHoverHighlight: (v) => setState(() => _ctaHover = v),
          onShowFocusHighlight: (v) => setState(() => _ctaFocused = v),
          actions: {
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (_) => scrollToSection(PortfolioSection.contact),
            ),
          },
          child: GestureDetector(
            onTap: () => scrollToSection(PortfolioSection.contact),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                border: Border.all(
                  color: _ctaFocused ? accent : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: Text(
                'Start a conversation →',
                style: Theme.of(context).textTheme.labelLarge!.copyWith(
                      color: _ctaHover ? accent : ink,
                      fontSize: 14,
                      decoration: _ctaHover
                          ? TextDecoration.underline
                          : TextDecoration.none,
                      decorationColor: accent,
                    ),
              ),
            ),
          ),
        ),
      ],
    );

    final rightColumn = Column(
      children: [
        Divider(color: borderColor, height: 1),
        for (int i = 0; i < _services.length; i += 2) ...[
          if (isMobile) ...[
            _ServiceRow(item: _services[i]),
            Divider(color: borderColor, height: 1),
            if (i + 1 < _services.length) ...[
              _ServiceRow(item: _services[i + 1]),
              Divider(color: borderColor, height: 1),
            ],
          ] else ...[
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 24),
                      child: _ServiceRow(item: _services[i]),
                    ),
                  ),
                  VerticalDivider(color: borderColor, width: 1),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 24),
                      child: i + 1 < _services.length
                          ? _ServiceRow(item: _services[i + 1])
                          : const SizedBox.shrink(),
                    ),
                  ),
                ],
              ),
            ),
            Divider(color: borderColor, height: 1),
          ],
        ],
      ],
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: spaceXl),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                leftColumn,
                const SizedBox(height: spaceMd),
                rightColumn,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 240, child: leftColumn),
                const SizedBox(width: 32),
                Expanded(child: rightColumn),
              ],
            ),
    );
  }
}

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.item});

  final _ServiceItem item;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.number,
            style: monoStyle(color: accent, fontSize: 11.5),
          ),
          const SizedBox(height: 8),
          Text(
            item.title,
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: ink,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            item.description,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: muted,
                  fontSize: 13.5,
                  height: 1.6,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            item.deliverables,
            style: monoStyle(
              color: muted,
              fontSize: 10.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}
