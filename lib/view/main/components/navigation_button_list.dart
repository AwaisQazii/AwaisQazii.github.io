import 'package:flutter_portfolio/view%20model/controller.dart';
import 'package:material_ui/material_ui.dart';

import 'navigation_button.dart';

class NavigationButtonList extends StatelessWidget {
  const NavigationButtonList({super.key});

  @override
  Widget build(BuildContext context) {
    final navSections = PortfolioSection.values
        .where((s) => s != PortfolioSection.home)
        .toList();

    return ValueListenableBuilder<PortfolioSection>(
      valueListenable: activeSectionNotifier,
      builder: (context, activeSection, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (int i = 0; i < navSections.length; i++) ...[
              NavigationTextButton(
                text: navSections[i].label,
                isActive: activeSection == navSections[i],
                onTap: () => scrollToSection(navSections[i]),
              ),
              if (i < navSections.length - 1) const SizedBox(width: 14),
            ],
          ],
        );
      },
    );
  }
}
