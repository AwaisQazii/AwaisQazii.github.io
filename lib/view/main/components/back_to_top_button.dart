import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';

class BackToTopButton extends StatefulWidget {
  const BackToTopButton({super.key});

  @override
  State<BackToTopButton> createState() => _BackToTopButtonState();
}

class _BackToTopButtonState extends State<BackToTopButton> {
  bool _visible = false;
  bool _hover = false;

  @override
  void initState() {
    super.initState();
    portfolioScrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onScroll());
  }

  void _onScroll() {
    final shouldShow = portfolioScrollController.hasClients &&
        portfolioScrollController.offset > 380;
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
    final emerald = isDark ? accentPrimary : accentPrimaryLightMode;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;

    return IgnorePointer(
      ignoring: !_visible,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 220),
        opacity: _visible ? 1.0 : 0.0,
        child: AnimatedScale(
          duration: const Duration(milliseconds: 220),
          scale: _visible ? 1.0 : 0.85,
          child: Tooltip(
            message: 'Back to top',
            child: MouseRegion(
              onEnter: (_) => setState(() => _hover = true),
              onExit: (_) => setState(() => _hover = false),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => scrollToSection(PortfolioSection.home),
                  customBorder: const CircleBorder(),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isDark ? darkColor : lightSurfaceColor,
                      border: Border.all(
                        color: _hover ? emerald : borderColor,
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(
                            alpha: isDark ? 0.35 : 0.1,
                          ),
                          blurRadius: 14,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.keyboard_arrow_up_rounded,
                      size: 22,
                      color: emerald,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
