import 'package:material_ui/material_ui.dart';

import '../../../res/constants.dart';

class MenuButton extends StatelessWidget {
  final VoidCallback? onTap;

  const MenuButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(),
        TweenAnimationBuilder(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 200),
          builder: (context, value, child) {
            return InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: defaultPadding * 2.0 * value,
                width: defaultPadding * 2.0 * value,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Theme.of(context).brightness == Brightness.dark
                        ? secondaryColor
                        : lightSurfaceColor,
                    border: Border.all(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? darkBorderColor
                          : lightBorderColor,
                    ),
                    boxShadow: [
                      BoxShadow(
                          color: accentPrimary.withValues(alpha: 0.25),
                          blurRadius: 10,
                          offset: const Offset(0, 2)),
                    ]),
                child: Center(
                  child: Icon(
                    Icons.menu,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? accentSecondary
                        : accentPrimary,
                    size: defaultPadding * 1.2 * value,
                  ),
                ),
              ),
            );
          },
        ),
        const Spacer(
          flex: 5,
        )
      ],
    );
  }
}
