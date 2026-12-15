import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import '../../../res/constants.dart';
import '../../../view model/responsive.dart';
import 'combine_subtitle.dart';
import 'description_text.dart';
import 'download_button.dart';
import 'headline_text.dart';
import 'hero_tech_card.dart';

class IntroBody extends StatelessWidget {
  const IntroBody({super.key});
  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsive.isDesktop(context);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isDesktop)
          const SizedBox(
            height: defaultPadding,
          ),
        const Responsive(
            desktop: MyPortfolioText(start: 40, end: 50),
            largeMobile: MyPortfolioText(start: 40, end: 35),
            mobile: MyPortfolioText(start: 35, end: 30),
            tablet: MyPortfolioText(start: 50, end: 40)),
        if (kIsWeb && Responsive.isLargeMobile(context))
          const SizedBox(height: defaultPadding / 2),
        const CombineSubtitleText(),
        const SizedBox(height: defaultPadding / 2),
        const Responsive(
          desktop: AnimatedDescriptionText(start: 14, end: 15),
          largeMobile: AnimatedDescriptionText(start: 14, end: 12),
          mobile: AnimatedDescriptionText(start: 14, end: 12),
          tablet: AnimatedDescriptionText(start: 17, end: 14),
        ),
        const SizedBox(
          height: defaultPadding * 2,
        ),
        const DownloadButton(),
        if (!isDesktop) ...[
          const SizedBox(height: defaultPadding * 2),
          const HeroTechCard(compact: true),
          const SizedBox(height: defaultPadding),
        ],
      ],
    );

    if (!isDesktop) {
      return content;
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Flexible(flex: 5, child: content),
        const SizedBox(width: defaultPadding * 2),
        const Flexible(flex: 4, child: HeroTechCard()),
        const SizedBox(width: defaultPadding * 2),
      ],
    );
  }
}
