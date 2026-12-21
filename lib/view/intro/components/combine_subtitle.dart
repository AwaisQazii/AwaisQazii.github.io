import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view/intro/components/subtitle_text.dart';

import '../../../view model/responsive.dart';

class CombineSubtitleText extends StatelessWidget {
  const CombineSubtitleText({super.key});

  @override
  Widget build(BuildContext context) {
    final accentColor = Theme.of(context).brightness == Brightness.dark
        ? accentPrimary
        : accentPrimaryLightMode;
    return Wrap(
      alignment: WrapAlignment.start,
      children: [
        const Responsive(
          desktop:
              AnimatedSubtitleText(start: 30, end: 40, text: 'Senior Flutter '),
          largeMobile:
              AnimatedSubtitleText(start: 30, end: 25, text: 'Senior Flutter '),
          mobile:
              AnimatedSubtitleText(start: 25, end: 20, text: 'Senior Flutter '),
          tablet:
              AnimatedSubtitleText(start: 40, end: 30, text: 'Senior Flutter '),
        ),
        Responsive(
          desktop: AnimatedSubtitleText(
              start: 30, end: 40, text: 'Developer ', color: accentColor),
          largeMobile: AnimatedSubtitleText(
              start: 30, end: 25, text: 'Developer ', color: accentColor),
          mobile: AnimatedSubtitleText(
              start: 25, end: 20, text: 'Developer ', color: accentColor),
          tablet: AnimatedSubtitleText(
              start: 40, end: 30, text: 'Developer ', color: accentColor),
        ),
      ],
    );
  }
}
