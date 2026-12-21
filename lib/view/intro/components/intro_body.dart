import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/view%20model/controller.dart';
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final emerald = isDark ? accentPrimary : accentPrimaryLightMode;

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isDesktop)
          const SizedBox(
            height: defaultPadding,
          ),
        Wrap(
          spacing: 10,
          runSpacing: 8,
          children: [
            _StatusBadge(
              label: 'AVAILABLE FOR WORK',
              emerald: emerald,
              isDark: isDark,
            ),
            _StatusBadge(
              label: 'SENIOR FLUTTER & FULL-STACK',
              emerald: emerald,
              isDark: isDark,
            ),
          ],
        ),
        const SizedBox(height: defaultPadding),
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
          height: defaultPadding * 1.8,
        ),
        Wrap(
          spacing: 14,
          runSpacing: 12,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const DownloadButton(),
            InkWell(
              onTap: () => scrollToSection(PortfolioSection.projects),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: defaultPadding / 1.5,
                  horizontal: defaultPadding * 1.6,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: isDark ? darkColor : lightSurfaceColor,
                  border: Border.all(
                    color: isDark ? darkBorderColor : lightBorderColor,
                    width: 1.2,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'View Work',
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                            color: isDark ? darkTextColor : lightTextColor,
                            letterSpacing: 1.1,
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(width: 6),
                    Icon(
                      Icons.arrow_downward_rounded,
                      size: 15,
                      color: emerald,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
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

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    required this.label,
    required this.emerald,
    required this.isDark,
  });

  final String label;
  final Color emerald;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: emerald.withValues(alpha: isDark ? 0.12 : 0.08),
        border: Border.all(
          color: emerald.withValues(alpha: isDark ? 0.35 : 0.28),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: emerald,
            ),
          ),
          const SizedBox(width: 7),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: emerald,
            ),
          ),
        ],
      ),
    );
  }
}
