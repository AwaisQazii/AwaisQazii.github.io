import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class TitleText extends StatelessWidget {
  const TitleText({
    super.key,
    required this.prefix,
    required this.title,
    this.indexLabel,
  });

  final String prefix;
  final String title;
  final String? indexLabel;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (indexLabel != null) ...[
          Text(
            indexLabel!,
            style: monoStyle(
              color: muted,
              fontSize: 11.5,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: spaceXs),
        ],
        Text(
          '$prefix $title'.trim(),
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: ink,
                fontSize: isMobile ? 28 : 36,
              ),
        ),
      ],
    );
  }
}
