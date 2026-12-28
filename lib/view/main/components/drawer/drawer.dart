import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';
import 'package:material_ui/material_ui.dart';

import 'about.dart';
import 'contact_icons.dart';
import 'my_skill.dart';
import 'personal_info.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = Theme.of(context).scaffoldBackgroundColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;

    final navSections = PortfolioSection.values
        .where((s) => s != PortfolioSection.home)
        .toList();

    return Drawer(
      backgroundColor: bg,
      shape: Border(right: BorderSide(color: borderColor, width: 1)),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const About(),
              const SizedBox(height: spaceSm),
              Divider(color: borderColor, height: 1),
              const SizedBox(height: spaceSm),
              Text(
                'SECTIONS',
                style: monoStyle(color: muted, fontSize: 10.5),
              ),
              const SizedBox(height: spaceXs),
              ...navSections.map(
                (section) => MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.of(context).pop();
                      scrollToSection(section);
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        border: Border(
                          bottom: BorderSide(
                            color: borderColor.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                      child: Text(
                        section.label,
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              color: ink,
                              fontWeight: FontWeight.w500,
                              fontSize: 14.5,
                            ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: spaceMd),
              const PersonalInfo(),
              const SizedBox(height: spaceMd),
              const MySKills(),
              const SizedBox(height: spaceMd),
              Divider(color: borderColor, height: 1),
              const SizedBox(height: spaceSm),
              const ContactIcon(),
            ],
          ),
        ),
      ),
    );
  }
}
