import 'package:flutter/material.dart';
import 'package:flutter_portfolio/main.dart';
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
    'APIs & Integrations',
    'Seamless integration with REST APIs, payment gateways, biometrics and third-party SDKs — so your app connects reliably with the systems your business already runs on.',
  ),
  _AboutItem(
    Icons.sensors,
    'IoT, Offline Sync & OCR',
    'Smart solutions that work in the real world: IoT-connected devices, offline-first data that auto-syncs, and OCR that turns paper into actionable data.',
  ),
  _AboutItem(
    Icons.architecture,
    'Clean Architecture & Code Quality',
    'Scalable, maintainable code built on clean architecture, solid state management and rigorous code reviews — your product stays easy to grow long after launch.',
  ),
  _AboutItem(
    Icons.rocket_launch_outlined,
    'Store Publishing & CI/CD',
    'End-to-end delivery to Google Play and the App Store with automated Git/CI/CD pipelines, ensuring smooth, predictable releases every sprint.',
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
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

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
              child: Text(
                'I\'m Owais Ahmed, a Senior Flutter Developer who turns ideas into '
                'polished, high-performing mobile and web products. I combine deep '
                'technical skill with business and management experience — so you get '
                'not just clean code, but a partner who understands your users, your '
                'deadlines and your bottom line.',
                textAlign: TextAlign.center,
                style: TextStyle(color: textColor, height: 1.7, fontSize: 15),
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
    final isDark = MyApp.of(context).notifier.value == ThemeMode.dark;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        transform: Matrix4.translationValues(0, _hover ? -6 : 0, 0),
        padding: const EdgeInsets.all(1.5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(colors: [Colors.pink, Colors.blue]),
          boxShadow: [
            BoxShadow(
              color: (isDark ? Colors.pink : Colors.grey)
                  .withValues(alpha: _hover ? 0.6 : 0.25),
              blurRadius: _hover ? 22 : 10,
              offset: const Offset(-2, 0),
            ),
            BoxShadow(
              color: (isDark ? Colors.blue : Colors.grey)
                  .withValues(alpha: _hover ? 0.6 : 0.25),
              blurRadius: _hover ? 22 : 10,
              offset: const Offset(2, 0),
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.all(defaultPadding),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18.5),
            color: isDark ? Colors.black : Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ShaderMask(
                    shaderCallback: (b) =>
                        const LinearGradient(colors: [Colors.pink, Colors.blue])
                            .createShader(b),
                    child:
                        Icon(widget.item.icon, color: Colors.white, size: 28),
                  ),
                  const SizedBox(width: defaultPadding / 2),
                  Expanded(
                    child: Text(
                      widget.item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: isDark ? Colors.amber : Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: defaultPadding / 2),
              Expanded(
                child: Text(
                  widget.item.description,
                  overflow: TextOverflow.fade,
                  style: TextStyle(
                    height: 1.5,
                    fontSize: 13,
                    color: isDark ? Colors.grey : Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
