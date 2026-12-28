import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';
import 'package:material_ui/material_ui.dart';

class BackToTopButton extends StatefulWidget {
  const BackToTopButton({super.key});

  @override
  State<BackToTopButton> createState() => _BackToTopButtonState();
}

class _BackToTopButtonState extends State<BackToTopButton> {
  bool _visible = false;
  bool _hover = false;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    portfolioScrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onScroll());
  }

  void _onScroll() {
    final shouldShow = portfolioScrollController.hasClients &&
        portfolioScrollController.offset > 360;
    if (shouldShow != _visible && mounted) {
      setState(() => _visible = shouldShow);
    }
  }

  @override
  void dispose() {
    portfolioScrollController.removeListener(_onScroll);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final surface = isDark ? darkColor : lightSecondarySurface;
    final ink = isDark ? darkTextColor : lightTextColor;
    final duration = motionDuration(context, 160);

    return IgnorePointer(
      ignoring: !_visible,
      child: AnimatedOpacity(
        duration: duration,
        curve: Curves.easeOutCubic,
        opacity: _visible ? 1.0 : 0.0,
        child: Tooltip(
          message: 'Back to top',
          child: FocusableActionDetector(
            mouseCursor: SystemMouseCursors.click,
            onShowHoverHighlight: (v) => setState(() => _hover = v),
            onShowFocusHighlight: (v) => setState(() => _focused = v),
            actions: {
              ActivateIntent: CallbackAction<ActivateIntent>(
                onInvoke: (_) => scrollToSection(PortfolioSection.home),
              ),
            },
            child: GestureDetector(
              onTap: () => scrollToSection(PortfolioSection.home),
              child: AnimatedContainer(
                duration: duration,
                curve: Curves.easeOutCubic,
                height: 38,
                width: 38,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: surface,
                  border: Border.all(
                    color: _focused || _hover ? accent : borderColor,
                    width: _focused ? 1.5 : 1,
                  ),
                ),
                child: Icon(
                  Icons.arrow_upward_rounded,
                  size: 16,
                  color: _hover ? accent : ink,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
