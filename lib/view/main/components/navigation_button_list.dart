import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';

import 'navigation_button.dart';

class NavigationButtonList extends StatelessWidget {
  const NavigationButtonList({super.key});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 200),
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: ValueListenableBuilder<PortfolioSection>(
            valueListenable: activeSectionNotifier,
            builder: (context, activeSection, _) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: PortfolioSection.values.map((section) {
                    return NavigationTextButton(
                      text: section.label,
                      isActive: activeSection == section,
                      onTap: () => scrollToSection(section),
                    );
                  }).toList(),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
