import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';
import 'package:flutter_portfolio/view/projects/components/title_text.dart';

import '../../res/constants.dart';
import '../../view model/responsive.dart';

class _ServiceItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final List<String> deliverables;

  const _ServiceItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.deliverables,
  });
}

const List<_ServiceItem> _services = [
  _ServiceItem(
    icon: Icons.rocket_launch_outlined,
    title: 'End-to-End MVP Development',
    subtitle:
        'Go from concept to a production-ready Android, iOS & Web app using a single Flutter codebase built for speed and scale.',
    deliverables: [
      'Product scoping & technical roadmap',
      'Pixel-perfect responsive UI/UX',
      'Rapid launch across mobile & web',
    ],
  ),
  _ServiceItem(
    icon: Icons.layers_outlined,
    title: 'Full-Stack & Backend APIs',
    subtitle:
        'Complete end-to-end engineering combining polished Flutter frontends with secure, scalable backend services and APIs.',
    deliverables: [
      'Custom REST APIs & database architecture',
      'Authentication, payment gateways & SDKs',
      'Reliable cloud & third-party integrations',
    ],
  ),
  _ServiceItem(
    icon: Icons.smart_toy_outlined,
    title: 'AI Chatbots & Smart Assistants',
    subtitle:
        'Build intelligent conversational experiences and AI-powered assistants tailored to your customers and business data.',
    deliverables: [
      'Custom AI chatbots for mobile & web apps',
      'LLM & knowledge-base assistant integration',
      'Interactive support & lead-capture bots',
    ],
  ),
  _ServiceItem(
    icon: Icons.storefront_outlined,
    title: 'Play Store & App Store Launch',
    subtitle:
        'Ship smoothly with complete release management—from store compliance and signing to staged rollouts and post-launch support.',
    deliverables: [
      'Google Play & App Store submission',
      'Enterprise security, biometrics & polish',
      'Post-launch updates & optimization',
    ],
  ),
];

class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isLargeMobile(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? defaultPadding : defaultPadding * 2,
        vertical: defaultPadding * 2,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const TitleText(prefix: 'How I Can', title: 'Help'),
          const SizedBox(height: defaultPadding),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Text(
              'Whether you\'re launching a new MVP, building full-stack APIs, '
              'or integrating custom AI chatbots into your product, here\'s how we can work together.',
              textAlign: TextAlign.center,
              style: TextStyle(color: textColor, height: 1.6, fontSize: 15),
            ),
          ),
          const SizedBox(height: defaultPadding * 2),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth < 760 ? 1 : 2;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _services.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: defaultPadding,
                  crossAxisSpacing: defaultPadding,
                  mainAxisExtent: isMobile ? 285 : 265,
                ),
                itemBuilder: (context, index) =>
                    _ServiceCard(item: _services[index]),
              );
            },
          ),
          const SizedBox(height: defaultPadding * 2),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? defaultPadding : defaultPadding * 2,
              vertical: defaultPadding * 1.4,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: isDark ? darkColor : lightSurfaceColor,
              border: Border.all(
                color: isDark ? darkBorderColor : lightBorderColor,
              ),
              boxShadow: [
                BoxShadow(
                  color: (isDark ? accentPrimary : Colors.black)
                      .withValues(alpha: isDark ? 0.14 : 0.05),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: defaultPadding,
              runSpacing: defaultPadding,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Have a project or idea in mind?',
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                            fontWeight: FontWeight.bold,
                            color: isDark ? darkTextColor : lightTextColor,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Let\'s discuss your goals, timeline, and the best path to launch.',
                      style: TextStyle(
                        color: isDark ? bodyTextColor : lightMutedTextColor,
                        fontSize: 13.5,
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () => scrollToSection(PortfolioSection.contact),
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: defaultPadding * 1.4,
                      vertical: defaultPadding * 0.75,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: isDark ? accentPrimary : accentPrimaryLightMode,
                      boxShadow: [
                        BoxShadow(
                          color: (isDark ? accentPrimary : accentPrimaryLightMode)
                              .withValues(alpha: isDark ? 0.32 : 0.2),
                          offset: const Offset(0, 4),
                          blurRadius: 14,
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Discuss Your Project',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.4,
                            fontSize: 13.5,
                          ),
                        ),
                        SizedBox(width: 8),
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatefulWidget {
  const _ServiceCard({required this.item});

  final _ServiceItem item;

  @override
  State<_ServiceCard> createState() => _ServiceCardState();
}

class _ServiceCardState extends State<_ServiceCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _hover ? -5 : 0, 0),
        padding: const EdgeInsets.all(defaultPadding * 1.15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: isDark
              ? (_hover ? secondaryColor : darkColor)
              : lightSurfaceColor,
          border: Border.all(
            color: _hover
                ? accentSecondary.withValues(alpha: 0.7)
                : (isDark ? darkBorderColor : lightBorderColor),
            width: _hover ? 1.2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: (isDark ? accentPrimary : Colors.black).withValues(
                  alpha: _hover ? (isDark ? 0.24 : 0.08) : (isDark ? 0.08 : 0.03)),
              blurRadius: _hover ? 24 : 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: accentPrimary.withValues(alpha: 0.12),
                  ),
                  child: Icon(
                    widget.item.icon,
                    color: isDark ? accentSecondary : accentPrimary,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 16,
                          color: isDark ? darkTextColor : lightTextColor,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              widget.item.subtitle,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                height: 1.55,
                fontSize: 13.5,
                color: isDark ? bodyTextColor : lightMutedTextColor,
              ),
            ),
            const SizedBox(height: 12),
            ...widget.item.deliverables.map(
              (point) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline_rounded,
                      size: 16,
                      color: isDark ? accentSecondary : accentPrimary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        point,
                        style: TextStyle(
                          fontSize: 12.5,
                          color: isDark ? darkTextColor.withValues(alpha: 0.85) : lightTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
