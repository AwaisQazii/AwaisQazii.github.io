import 'package:material_ui/material_ui.dart';

import '../../../res/constants.dart';
import '../../../view model/responsive.dart';

class _ImpactStat {
  final String value;
  final String label;
  final IconData icon;

  const _ImpactStat(this.value, this.label, this.icon);
}

const List<_ImpactStat> _impactStats = [
  _ImpactStat('5+', 'Years Experience', Icons.workspace_premium_outlined),
  _ImpactStat('10+', 'Production Apps', Icons.phone_android_rounded),
  _ImpactStat('FinTech', '& Enterprise Scale', Icons.account_balance_outlined),
];

class ImpactStatsBar extends StatelessWidget {
  const ImpactStatsBar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isCompact = Responsive.isLargeMobile(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isCompact ? defaultPadding : defaultPadding * 1.5,
        vertical: defaultPadding * 1.15,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: isDark ? darkColor : lightSurfaceColor,
        border: Border.all(
          color: isDark ? darkBorderColor : lightBorderColor,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: (isDark ? accentPrimary : Colors.black)
                .withValues(alpha: isDark ? 0.14 : 0.05),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final crossAxisCount = constraints.maxWidth < 560 ? 1 : 3;
          return GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _impactStats.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              mainAxisSpacing: defaultPadding,
              crossAxisSpacing: defaultPadding,
              mainAxisExtent: isCompact ? 96 : 86,
            ),
            itemBuilder: (context, index) {
              final stat = _impactStats[index];
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: (isDark ? accentPrimary : accentPrimary)
                          .withValues(alpha: 0.12),
                    ),
                    child: Icon(
                      stat.icon,
                      color: isDark ? accentSecondary : accentPrimary,
                      size: isCompact ? 22 : 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Flexible(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          stat.value,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge!
                              .copyWith(
                                color: isDark ? darkTextColor : lightTextColor,
                                fontWeight: FontWeight.w800,
                                fontSize: isCompact ? 18 : 22,
                              ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          stat.label,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: isCompact ? 11.5 : 13,
                            fontWeight: FontWeight.w500,
                            color: isDark ? bodyTextColor : lightMutedTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
