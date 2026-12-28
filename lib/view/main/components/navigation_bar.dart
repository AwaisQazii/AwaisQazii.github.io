import 'package:flutter_portfolio/main.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';
import 'package:material_ui/material_ui.dart';

import 'navigation_button_list.dart';

class TopNavigationBar extends StatefulWidget {
  const TopNavigationBar({super.key});

  @override
  State<TopNavigationBar> createState() => _TopNavigationBarState();
}

class _TopNavigationBarState extends State<TopNavigationBar> {
  bool _brandHover = false;
  bool _brandFocused = false;
  bool _themeHover = false;
  bool _themeFocused = false;
  bool _menuHover = false;
  bool _menuFocused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: isDark ? bgColor : primaryColor,
        border: Border(
          bottom: BorderSide(color: borderColor, width: 1),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: contentMaxWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20.0 : 40.0,
              vertical: 14,
            ),
            child: Row(
              children: [
                // Brand / Home link
                FocusableActionDetector(
                  mouseCursor: SystemMouseCursors.click,
                  onShowFocusHighlight: (v) =>
                      setState(() => _brandFocused = v),
                  onShowHoverHighlight: (v) =>
                      setState(() => _brandHover = v),
                  actions: {
                    ActivateIntent: CallbackAction<ActivateIntent>(
                      onInvoke: (_) => scrollToSection(PortfolioSection.home),
                    ),
                  },
                  child: GestureDetector(
                    onTap: () => scrollToSection(PortfolioSection.home),
                    child: AnimatedContainer(
                      duration: motionDuration(context, 140),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(
                          color: _brandFocused ? accent : Colors.transparent,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            height: 28,
                            width: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: borderColor, width: 1),
                            ),
                            child: ClipOval(
                              child: Image.asset(
                                'assets/images/profile.jpg',
                                width: 28,
                                height: 28,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Owais Ahmed',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .copyWith(
                                  color: _brandHover ? accent : ink,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14.5,
                                  letterSpacing: -0.1,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const Spacer(),

                // Desktop Navigation
                if (!isMobile) ...[
                  const NavigationButtonList(),
                  const SizedBox(width: 20),
                ],

                // Quiet hairline theme toggle
                Tooltip(
                  message: isDark ? 'Switch to light mode' : 'Switch to dark mode',
                  child: FocusableActionDetector(
                    mouseCursor: SystemMouseCursors.click,
                    onShowFocusHighlight: (v) =>
                        setState(() => _themeFocused = v),
                    onShowHoverHighlight: (v) =>
                        setState(() => _themeHover = v),
                    actions: {
                      ActivateIntent: CallbackAction<ActivateIntent>(
                        onInvoke: (_) => MyApp.of(context).toggleTheme(),
                      ),
                    },
                    child: GestureDetector(
                      onTap: () => MyApp.of(context).toggleTheme(),
                      child: AnimatedContainer(
                        duration: motionDuration(context, 150),
                        curve: Curves.easeOutCubic,
                        height: 34,
                        width: 34,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: _themeHover
                              ? (isDark ? darkColor : lightSurfaceColor)
                              : Colors.transparent,
                          border: Border.all(
                            color: _themeFocused
                                ? accent
                                : (_themeHover ? accent : borderColor),
                            width: _themeFocused ? 1.5 : 1,
                          ),
                        ),
                        child: Icon(
                          isDark
                              ? Icons.light_mode_outlined
                              : Icons.dark_mode_outlined,
                          size: 16,
                          color: _themeHover ? ink : muted,
                        ),
                      ),
                    ),
                  ),
                ),

                // Mobile-only drawer button (never shown on desktop)
                if (isMobile) ...[
                  const SizedBox(width: 10),
                  FocusableActionDetector(
                    mouseCursor: SystemMouseCursors.click,
                    onShowFocusHighlight: (v) =>
                        setState(() => _menuFocused = v),
                    onShowHoverHighlight: (v) =>
                        setState(() => _menuHover = v),
                    actions: {
                      ActivateIntent: CallbackAction<ActivateIntent>(
                        onInvoke: (_) => Scaffold.of(context).openDrawer(),
                      ),
                    },
                    child: GestureDetector(
                      onTap: () => Scaffold.of(context).openDrawer(),
                      child: AnimatedContainer(
                        duration: motionDuration(context, 150),
                        curve: Curves.easeOutCubic,
                        height: 34,
                        width: 34,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: _menuHover
                              ? (isDark ? darkColor : lightSurfaceColor)
                              : Colors.transparent,
                          border: Border.all(
                            color: _menuFocused ? accent : borderColor,
                            width: _menuFocused ? 1.5 : 1,
                          ),
                        ),
                        child: Icon(
                          Icons.menu_rounded,
                          size: 18,
                          color: ink,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
