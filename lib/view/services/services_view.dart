import 'package:flutter/material.dart';
import 'package:flutter_portfolio/main.dart';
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
      'REST API, payment & auth integration',
    ],
  ),
  _ServiceItem(
    icon: Icons.auto_awesome_motion_outlined,
    title: 'Enterprise App Modernization',
    subtitle:
        'Transform slow or legacy apps into maintainable, high-performing Flutter products trusted by enterprise and FinTech teams.',
    deliverables: [
      'Migration to modern Flutter & Dart',
      'Offline-first sync & performance tuning',
      'Biometrics, security & compliance polish',
    ],
  ),
  _ServiceItem(
    icon: Icons.architecture_outlined,
    title: 'Technical Architecture & Code Audits',
    subtitle:
        'Eliminate tech debt and unblock your engineering team with Clean Architecture reviews, refactoring plans, and hands-on mentoring.',
    deliverables: [
      'Codebase & state management audit',
      'Clean Architecture & modularization',
      'CI/CD automation & team code reviews',
    ],
  ),
  _ServiceItem(
    icon: Icons.storefront_outlined,
    title: 'Play Store & App Store Launch',
    subtitle:
        'Ship smoothly with complete release management—from store compliance and signing to staged rollouts and post-launch support.',
    deliverables: [
      'Google Play & App Store submission',
      'Release pipelines & crash monitoring',
      'Post-launch updates & optimization',
    ],
  ),
];

class ServicesView extends StatelessWidget {
  const ServicesView({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = Responsive.isLargeMobile(context);
    final isDark = MyApp.of(context).notifier.value == ThemeMode.dark;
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
              'Whether you\'re launching a new product, scaling an enterprise app, '
              'or strengthening your mobile architecture, here\'s how we can work together.',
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
            padding: const EdgeInsets.all(1.5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(colors: [Colors.pink, Colors.blue]),
            ),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: isMobile ? defaultPadding : defaultPadding * 2,
                vertical: defaultPadding * 1.3,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.5),
                color: isDark ? Colors.black : Colors.white,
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
                              color: isDark ? Colors.white : Colors.black,
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Let\'s discuss your goals, timeline, and the best path to launch.',
                        style: TextStyle(
                          color: isDark ? Colors.grey : Colors.black87,
                          fontSize: 13.5,
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () => scrollToSection(PortfolioSection.contact),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: defaultPadding * 1.4,
                        vertical: defaultPadding * 0.75,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        gradient: LinearGradient(
                          colors: [Colors.pink, Colors.blue.shade900],
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.blue,
                            offset: Offset(0, -1),
                            blurRadius: 6,
                          ),
                          BoxShadow(
                            color: Colors.red,
                            offset: Offset(0, 1),
                            blurRadius: 6,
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
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.8,
                              fontSize: 13,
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
    final isDark = MyApp.of(context).notifier.value == ThemeMode.dark;

    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _hover ? -6 : 0, 0),
        padding: const EdgeInsets.all(1.5),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(colors: [Colors.pink, Colors.blue]),
          boxShadow: [
            BoxShadow(
              color: (isDark ? Colors.pink : Colors.grey)
                  .withValues(alpha: _hover ? 0.55 : 0.2),
              blurRadius: _hover ? 22 : 10,
              offset: const Offset(-2, 0),
            ),
            BoxShadow(
              color: (isDark ? Colors.blue : Colors.grey)
                  .withValues(alpha: _hover ? 0.55 : 0.2),
              blurRadius: _hover ? 22 : 10,
              offset: const Offset(2, 0),
            ),
          ],
        ),
        child: Container(
          padding: const EdgeInsets.all(defaultPadding * 1.15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.5),
            color: isDark ? Colors.black : Colors.white,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Colors.pink, Colors.blue],
                    ).createShader(bounds),
                    child: Icon(
                      widget.item.icon,
                      color: Colors.white,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      widget.item.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isDark ? Colors.amber : Colors.black,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                widget.item.subtitle,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  height: 1.5,
                  fontSize: 13.5,
                  color: isDark ? Colors.grey[300] : Colors.black87,
                ),
              ),
              const SizedBox(height: 12),
              ...widget.item.deliverables.map(
                (point) => Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        size: 16,
                        color: Colors.pinkAccent,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          point,
                          style: TextStyle(
                            fontSize: 12.5,
                            color: isDark ? Colors.grey : Colors.black87,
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
      ),
    );
  }
}
