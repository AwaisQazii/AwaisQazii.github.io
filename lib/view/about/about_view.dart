import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class _Capability {
  final String title;
  final String details;

  const _Capability(this.title, this.details);
}

const List<_Capability> _capabilities = [
  _Capability(
    'Mobile & Cross-Platform',
    'Flutter, Dart, React Native, GetX, Riverpod, BLoC, custom packages, offline-first SQLite sync.',
  ),
  _Capability(
    'FinTech & Enterprise Integrations',
    'SBP-compliant banking flows, digital CNIC onboarding, payment gateways, REST APIs, WebViews, deep linking, push notifications, and LLM chatbots.',
  ),
  _Capability(
    'Release, OTA & Security',
    'Shorebird over-the-air updates, Fastlane release pipelines, VAPT hardening, Google Play & App Store compliance.',
  ),
  _Capability(
    'Client Discovery & Delivery',
    'On-site client kickoffs, business requirement sessions, SOW drafting, sprint planning, cost-effective scoping, and team mentoring.',
  ),
];

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '04 / ABOUT',
          style: monoStyle(color: muted, fontSize: 11.5, letterSpacing: 0.7),
        ),
        const SizedBox(height: spaceXs),
        Text(
          'Background &\nhow I work',
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: ink,
                fontSize: isMobile ? 28 : 34,
              ),
        ),
        const SizedBox(height: spaceSm),
        Text(
          'Karachi, Pakistan\n5+ years shipping mobile\nFlutter · React Native · APIs',
          style: monoStyle(
            color: muted,
            fontSize: 11.5,
            height: 1.7,
          ),
        ),
      ],
    );

    final rightColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'I\'m Owais Ahmed, a Senior Mobile & Full-Stack Engineer who works across both the technical architecture and the business side of shipping products. I focus on clear trade-offs, security, and keeping long-term maintenance manageable.',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                color: ink,
                fontSize: isMobile ? 15.5 : 16.5,
                height: 1.7,
              ),
        ),
        const SizedBox(height: spaceSm),
        Text(
          // 'Beyond writing code, I run client-side discovery, onboarding, and business requirement sessions with enterprise organizations including Upaisa, LOLC, and K-Electric (KE)—helping draft SOWs and scope cost-effective delivery plans. Across Flutter and React Native, I build security-first SBP-compliant FinTech and enterprise apps covering digital onboarding, third-party and payment integrations, deep linking, WebViews, push notifications, custom packages, Shorebird OTA updates, Fastlane release pipelines, and full App Store and Google Play compliance.',
          'Beyond writing code, I run client-side discovery, onboarding, and business requirement sessions with enterprise organizations including K-Electric (KE), NRSP Bank, and Toyota (IMC)—helping draft SOWs and scope cost-effective delivery plans. Across Flutter and React Native, I build security-first SBP-compliant FinTech and enterprise apps covering digital onboarding, third-party and payment integrations, deep linking, WebViews, push notifications, custom packages, Shorebird OTA updates, Fastlane release pipelines, and full App Store and Google Play compliance.',
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: muted,
                fontSize: 14.5,
                height: 1.72,
              ),
        ),
        const SizedBox(height: spaceLg),

        // Hairline-separated capabilities list (replaces 9 repetitive rounded boxes)
        Divider(color: borderColor, height: 1),
        for (final item in _capabilities) ...[
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                              color: ink,
                              fontSize: 14,
                            ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.details,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                              color: muted,
                              fontSize: 13.5,
                              height: 1.55,
                            ),
                      ),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: 220,
                        child: Text(
                          item.title,
                          style:
                              Theme.of(context).textTheme.titleSmall!.copyWith(
                                    color: ink,
                                    fontSize: 14,
                                  ),
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Text(
                          item.details,
                          style:
                              Theme.of(context).textTheme.bodyMedium!.copyWith(
                                    color: muted,
                                    fontSize: 13.5,
                                    height: 1.55,
                                  ),
                        ),
                      ),
                    ],
                  ),
          ),
          Divider(color: borderColor, height: 1),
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
