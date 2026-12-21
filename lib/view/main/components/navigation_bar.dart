import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/view%20model/responsive.dart';
import 'package:flutter_portfolio/view/intro/components/side_menu_button.dart';
import 'package:flutter_portfolio/view/main/components/connect_button.dart';

import '../../../main.dart';
import '../../../res/constants.dart';
import 'navigation_button_list.dart';

class TopNavigationBar extends StatefulWidget {
  const TopNavigationBar({super.key});

  @override
  State<TopNavigationBar> createState() => _TopNavigationBarState();
}

class _TopNavigationBarState extends State<TopNavigationBar> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: (isDark ? bgColor : primaryColor).withValues(alpha: 0.92),
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? darkBorderColor.withValues(alpha: 0.85)
                : lightBorderColor,
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: defaultPadding,
              vertical: 12,
            ),
            child: !Responsive.isLargeMobile(context)
                ? Tooltip(
                    message: 'Open profile',
                    child: InkWell(
                      onTap: () => Scaffold.of(context).openDrawer(),
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        height: 44,
                        width: 44,
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isDark ? accentPrimary : accentPrimaryLightMode,
                          boxShadow: [
                            BoxShadow(
                              color: (isDark
                                      ? accentPrimary
                                      : accentPrimaryLightMode)
                                  .withValues(alpha: 0.25),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/profile.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  )
                : MenuButton(
                    onTap: () => Scaffold.of(context).openDrawer(),
                  ),
          ),
          const Spacer(
            flex: 2,
          ),
          if (!Responsive.isLargeMobile(context))
            const Flexible(flex: 6, child: NavigationButtonList()),
          const Spacer(
            flex: 2,
          ),
          const ConnectButton(),
          const Spacer(),
          buildThemeToggle(isDark),
          const Spacer(),
        ],
      ),
    );
  }

  Widget buildThemeToggle(bool isDark) {
    final myApp = MyApp.of(context);
    return Tooltip(
      message: isDark ? 'Switch to light mode' : 'Switch to dark mode',
      child: InkWell(
        onTap: () {
          setState(() {
            myApp.notifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
          });
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: isDark ? secondaryColor : lightSurfaceColor,
            border: Border.all(
              color: isDark ? darkBorderColor : lightBorderColor,
            ),
          ),
          child: Icon(
            isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
            size: 18,
            color: isDark ? accentSecondary : accentPrimary,
          ),
        ),
      ),
    );
  }
}
