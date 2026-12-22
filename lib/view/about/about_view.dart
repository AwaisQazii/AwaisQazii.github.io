import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/view/about/components/impact_stats_bar.dart';
import 'package:flutter_portfolio/view/projects/components/title_text.dart';

import '../../res/constants.dart';
import '../../view model/responsive.dart';

class _AboutItem {
  final IconData icon;
  final String title;
  final String description;
  const _AboutItem(this.icon, this.title, this.description);
}

const List<_AboutItem> _aboutItems = [
  _AboutItem(
    Icons.flutter_dash,
    'Flutter & Dart Expertise',
    'I build fast, beautiful, pixel-perfect apps for Android, iOS and Web from a single codebase — cutting your development cost and time-to-market without compromising quality.',
  ),
  _AboutItem(
    Icons.account_balance_wallet_outlined,
    'FinTech, Banking & Loyalty',
    'From NRSP EasyCash digital banking to Toyota Rewards loyalty and MensaPay wallets, I deliver secure, compliant and trusted financial experiences used by real customers every day.',
  ),
  _AboutItem(
    Icons.hub_outlined,
    'Full-Stack & API Development',
    'I design and develop custom REST APIs, backend services, databases, payment gateways, and third-party SDK integrations—connecting your app seamlessly to every system your business runs on.',
  ),
  _AboutItem(
    Icons.smart_toy_outlined,
    'AI Chatbots & Smart Assistants',
    'I build custom AI chatbots and LLM-powered assistants for mobile and web apps—helping businesses engage customers, answer queries, and capture leads around the clock.',
  ),
  _AboutItem(
    Icons.sensors,
    'IoT, Offline Sync & OCR',
    'Smart solutions that work in the real world: IoT-connected devices, offline-first data that auto-syncs, and OCR that turns paper into actionable data.',
  ),
  _AboutItem(
    Icons.rocket_launch_outlined,
    'Play Store & App Store Launch',
    'End-to-end delivery to Google Play and the App Store with smooth release management, store compliance, and reliable post-launch updates.',
  ),
  _AboutItem(
    Icons.groups_outlined,
    'Leadership & Mentoring',
    'I lead and mentor development teams, align them on clear goals and foster a culture of ownership that consistently ships high-quality work on time.',
  ),
  _AboutItem(
    Icons.insights_outlined,
    'Project & Product Management',
    'Agile, Scrum and sprint planning that keep scope, budget and timelines under control — with transparent progress so you always know where your product stands.',
  ),
  _AboutItem(
    Icons.handshake_outlined,
    'Client & Business Strategy',
    'I translate business goals into technical roadmaps through requirement analysis and close stakeholder collaboration, building products that drive real ROI.',
  ),
];

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isLargeMobile(context);
    final crossAxisCount = isMobile
        ? 1
        : Responsive.isTablet(context)
            ? 2
            : 3;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final mutedColor = isDark ? bodyTextColor : lightMutedTextColor;
    final strongColor = isDark ? darkTextColor : lightTextColor;
    final leadBoldStyle = TextStyle(
      color: strongColor,
      fontWeight: FontWeight.w700,
    );
    final strongStyle = TextStyle(
      color: strongColor,
      fontWeight: FontWeight.w600,
    );

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? defaultPadding : defaultPadding * 2,
        vertical: defaultPadding * 1.5,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ImpactStatsBar(),
          const SizedBox(height: defaultPadding * 2.5),
          const TitleText(prefix: 'About', title: 'Me'),
          const SizedBox(height: defaultPadding),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    color: isDark
                        ? darkTextColor.withValues(alpha: 0.9)
                        : lightTextColor,
                    height: 1.7,
                    fontSize: 15.5,
                  ),
                  children: [
                    const TextSpan(text: 'I\'m '),
                    TextSpan(text: 'Owais Ahmed', style: leadBoldStyle),
                    const TextSpan(text: ', a '),
                    TextSpan(
                      text: 'Senior Mobile & Full-Stack Engineer',
                      style: leadBoldStyle,
                    ),
                    const TextSpan(
                      text:
                          ' partnering with enterprise leaders and high-growth teams to architect resilient, scalable digital products. Bridging ',
                    ),
                    TextSpan(
                      text: 'technical architecture with business execution',
                      style: leadBoldStyle,
                    ),
                    const TextSpan(
                      text:
                          ', I deliver solutions built around security, measurable ROI, and long-term product velocity—not just code.',
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: defaultPadding * 0.85),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(
                    color: mutedColor,
                    height: 1.7,
                    fontSize: 14.5,
                  ),
                  children: [
                    const TextSpan(
                      text:
                          'Beyond engineering, I actively lead client-side discovery, onboarding, and business requirement sessions with enterprise organizations including ',
                    ),
                    TextSpan(
                      text: 'Upaisa, LOLC, and K-Electric (KE)',
                      style: strongStyle,
                    ),
                    const TextSpan(text: '—supporting project management, '),
                    TextSpan(text: 'SOW creation', style: strongStyle),
                    const TextSpan(
                      text: ', and cost-effective delivery. Across ',
                    ),
                    TextSpan(text: 'Flutter', style: strongStyle),
                    const TextSpan(text: ' and '),
                    TextSpan(text: 'React Native', style: strongStyle),
                    const TextSpan(text: ', I build security-first '),
                    TextSpan(text: 'SBP-compliant FinTech', style: strongStyle),
                    const TextSpan(
                      text:
                          ' and enterprise apps featuring digital onboarding, third-party & payment integrations, deep linking, WebViews, push notifications, custom packages, OTA updates via ',
                    ),
                    TextSpan(text: 'Shorebird', style: strongStyle),
                    const TextSpan(text: ', and automated '),
                    TextSpan(text: 'Fastlane', style: strongStyle),
                    const TextSpan(text: ' releases with full '),
                    TextSpan(
                      text: 'App Store & Google Play compliance',
                      style: strongStyle,
                    ),
                    const TextSpan(text: '.'),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: defaultPadding * 2),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _aboutItems.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: defaultPadding,
              crossAxisSpacing: defaultPadding,
              mainAxisExtent: isMobile ? 215 : 205,
            ),
            itemBuilder: (context, index) =>
                _AboutCard(item: _aboutItems[index]),
          ),
          const SizedBox(height: defaultPadding * 2),
        ],
      ),
    );
  }
}

class _AboutCard extends StatefulWidget {
  const _AboutCard({required this.item});
  final _AboutItem item;

  @override
  State<_AboutCard> createState() => _AboutCardState();
}

class _AboutCardState extends State<_AboutCard> {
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
        padding: const EdgeInsets.all(defaultPadding),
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
              color: (isDark ? accentPrimary : Colors.black)
                  .withValues(alpha: _hover ? (isDark ? 0.24 : 0.08) : (isDark ? 0.08 : 0.03)),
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
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: accentPrimary.withValues(alpha: 0.12),
                  ),
                  child: Icon(
                    widget.item.icon,
                    color: isDark ? accentSecondary : accentPrimary,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.titleSmall!.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: isDark ? darkTextColor : lightTextColor,
                        ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Text(
                widget.item.description,
                overflow: TextOverflow.fade,
                style: TextStyle(
                  height: 1.55,
                  fontSize: 13,
                  color: isDark ? bodyTextColor : lightMutedTextColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
