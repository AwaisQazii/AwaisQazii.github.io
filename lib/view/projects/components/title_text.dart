import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/res/constants.dart';

import '../../../view model/responsive.dart';

class TitleText extends StatelessWidget {
  const TitleText({super.key, required this.prefix, required this.title});

  final String prefix;
  final String title;

  @override
  Widget build(BuildContext context) {
    final fontSize = !Responsive.isDesktop(context)
        ? Responsive.isLargeMobile(context)
            ? 26.0
            : 34.0
        : 46.0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          '$prefix ',
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: Theme.of(context).textTheme.bodyMedium?.color,
                fontSize: fontSize,
                fontWeight: FontWeight.w800,
              ),
        ),
        Text(
          title,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: Theme.of(context).brightness == Brightness.dark
                    ? accentPrimary
                    : accentPrimaryLightMode,
                fontSize: fontSize,
                fontWeight: FontWeight.w800,
              ),
        ),
      ],
    );
  }
}
