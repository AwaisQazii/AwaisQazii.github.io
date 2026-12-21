import 'package:material_ui/material_ui.dart';
import '../../../res/constants.dart';

class NavigationTextButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final bool isActive;

  const NavigationTextButton({
    super.key,
    required this.onTap,
    required this.text,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final defaultColor = isDark ? bodyTextColor : lightMutedTextColor;
    final activeColor = isDark ? darkTextColor : lightTextColor;
    return TextButton(
      onPressed: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: Theme.of(context).textTheme.labelMedium!.copyWith(
                  fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                  color: isActive ? activeColor : defaultColor,
                ),
          ),
          const SizedBox(height: 4),
          AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            height: 2,
            width: isActive ? 24 : 0,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              color: isDark ? accentSecondary : accentPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
