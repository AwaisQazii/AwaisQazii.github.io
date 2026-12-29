import 'package:flutter_portfolio/model/experience_model.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class ExperienceView extends StatelessWidget {
  const ExperienceView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;

    final leftColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '02 / EXPERIENCE',
          style: monoStyle(color: muted, fontSize: 11.5, letterSpacing: 0.7),
        ),
        const SizedBox(height: spaceXs),
        Text(
          'Career timeline &\nproduct ownership',
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
                color: ink,
                fontSize: isMobile ? 28 : 34,
              ),
        ),
        const SizedBox(height: spaceSm),
        Text(
          'Jun 2022 – Present\nKarachi, Pakistan\nFlutter · Node.js · Team Lead',
          style: monoStyle(
            color: muted,
            fontSize: 11.5,
            height: 1.7,
          ),
        ),
      ],
    );

    final rightColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Part 1: Chronological Career Timeline
        for (int i = 0; i < careerTimeline.length; i++) ...[
          _CompanyTimelineBlock(company: careerTimeline[i]),
          if (i < careerTimeline.length - 1) ...[
            const SizedBox(height: 24),
            Divider(color: borderColor, height: 1),
            const SizedBox(height: 24),
          ],
        ],

        // Part 2: Featured Delivery Highlights
        const SizedBox(height: spaceLg),
        Divider(color: borderColor, height: 1),
        const SizedBox(height: spaceMd),
        Text(
          'FEATURED DELIVERY HIGHLIGHTS',
          style: monoStyle(color: muted, fontSize: 11, letterSpacing: 0.7),
        ),
        const SizedBox(height: spaceMd),
        for (int i = 0; i < experienceList.length; i++) ...[
          _DeliveryHighlightItem(entry: experienceList[i]),
          if (i < experienceList.length - 1) ...[
            const SizedBox(height: 24),
            Divider(color: borderColor, height: 1),
            const SizedBox(height: 24),
          ],
        ],
      ],
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: spaceXl),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                leftColumn,
                const SizedBox(height: spaceMd),
                rightColumn,
              ],
            )
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 240, child: leftColumn),
                const SizedBox(width: 32),
                Expanded(child: rightColumn),
              ],
            ),
    );
  }
}

class _CompanyTimelineBlock extends StatelessWidget {
  const _CompanyTimelineBlock({required this.company});

  final CareerCompany company;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              company.company,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: ink,
                    fontSize: isMobile ? 19 : 21,
                  ),
            ),
            Text(
              '${company.employmentType} · ${company.location}',
              style: monoStyle(color: muted, fontSize: 11),
            ),
          ],
        ),
        const SizedBox(height: 16),
        for (int i = 0; i < company.roles.length; i++)
          _CareerRoleRow(
            role: company.roles[i],
            hasTopRail: i > 0,
            hasBottomRail: i < company.roles.length - 1,
          ),
      ],
    );
  }
}

class _CareerRoleRow extends StatelessWidget {
  const _CareerRoleRow({
    required this.role,
    required this.hasTopRail,
    required this.hasBottomRail,
  });

  final CareerRole role;
  final bool hasTopRail;
  final bool hasBottomRail;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;
    final nodeSurface = isDark ? bgColor : primaryColor;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: isMobile ? 20 : 24,
            child: Column(
              children: [
                if (hasTopRail)
                  Container(
                    width: 1,
                    height: 8,
                    color: borderColor,
                  )
                else
                  const SizedBox(height: 8),
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: role.isCurrent ? accent : nodeSurface,
                    border: Border.all(
                      color: role.isCurrent ? accent : borderColor,
                      width: 1.5,
                    ),
                  ),
                ),
                if (hasBottomRail)
                  Expanded(
                    child: Center(
                      child: Container(
                        width: 1,
                        color: borderColor,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: hasBottomRail ? 24 : 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        role.title,
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                              color: ink,
                              fontSize: 15.5,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      if (role.isCurrent)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: accent.withValues(alpha: 0.35),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            'PRESENT',
                            style: monoStyle(
                              color: accent,
                              fontSize: 9.5,
                              letterSpacing: 0.6,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 10,
                    runSpacing: 2,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        role.period,
                        style: monoStyle(color: muted, fontSize: 11.5),
                      ),
                      if (role.subtitle != null) ...[
                        Text(
                          '·',
                          style: monoStyle(color: muted, fontSize: 11.5),
                        ),
                        Text(
                          role.subtitle!,
                          style: monoStyle(
                            color: accent,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    role.summary,
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: muted,
                          fontSize: 13.5,
                          height: 1.6,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    role.skills.join('  ·  '),
                    style: monoStyle(color: muted, fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DeliveryHighlightItem extends StatelessWidget {
  const _DeliveryHighlightItem({required this.entry});

  final ExperienceEntry entry;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < mobileBreakpoint;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    final headerText = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${entry.domain.toUpperCase()} · ${entry.organization.toUpperCase()}',
          style: monoStyle(
            color: accent,
            fontSize: 10.5,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 3),
        Wrap(
          spacing: 10,
          runSpacing: 2,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              entry.title,
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                    color: ink,
                    fontSize: isMobile ? 19 : 21,
                  ),
            ),
            Text(
              entry.role,
              style: Theme.of(context).textTheme.bodySmall!.copyWith(
                    color: muted,
                    fontSize: 13,
                  ),
            ),
          ],
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 40,
              width: 40,
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
                border: Border.all(color: borderColor, width: 1),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(
                  entry.image,
                  width: 26,
                  height: 26,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(child: headerText),
            if (!isMobile && entry.link != null) ...[
              const SizedBox(width: 12),
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: _StoreLink(
                  label: 'Google Play ↗',
                  onTap: () => launchUrl(Uri.parse(entry.link!)),
                ),
              ),
            ],
          ],
        ),
        if (isMobile && entry.link != null) ...[
          const SizedBox(height: 10),
          _StoreLink(
            label: 'Google Play ↗',
            onTap: () => launchUrl(Uri.parse(entry.link!)),
          ),
        ],
        const SizedBox(height: 14),
        Text(
          entry.summary,
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                color: ink.withValues(alpha: 0.92),
                fontSize: 14,
                fontWeight: FontWeight.w500,
                height: 1.6,
              ),
        ),
        const SizedBox(height: 12),
        for (int i = 0; i < entry.highlights.length; i++) ...[
          Padding(
            padding: EdgeInsets.only(
              bottom: i < entry.highlights.length - 1 ? 8 : 0,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '—',
                  style: monoStyle(
                    color: muted,
                    fontSize: 12,
                    height: 1.55,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    entry.highlights[i],
                    style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: muted,
                          fontSize: 13.5,
                          height: 1.55,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 14),
        Text(
          entry.tags.join('  ·  '),
          style: monoStyle(color: muted, fontSize: 11),
        ),
      ],
    );
  }
}

class _StoreLink extends StatefulWidget {
  const _StoreLink({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  State<_StoreLink> createState() => _StoreLinkState();
}

class _StoreLinkState extends State<_StoreLink> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? darkTextColor : lightTextColor;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;

    return FocusableActionDetector(
      mouseCursor: SystemMouseCursors.click,
      onShowHoverHighlight: (v) => setState(() => _hovered = v),
      onShowFocusHighlight: (v) => setState(() => _focused = v),
      actions: {
        ActivateIntent: CallbackAction<ActivateIntent>(
          onInvoke: (_) => widget.onTap(),
        ),
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: motionDuration(context, 150),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(3),
            border: Border.all(
              color: _focused ? accent : Colors.transparent,
              width: 1.5,
            ),
          ),
          child: Text(
            widget.label,
            style: monoStyle(
              color: _hovered ? accent : ink,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ).copyWith(
              decoration:
                  _hovered ? TextDecoration.underline : TextDecoration.none,
              decorationColor: accent,
            ),
          ),
        ),
      ),
    );
  }
}
