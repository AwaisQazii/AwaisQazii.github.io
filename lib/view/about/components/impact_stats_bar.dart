import 'package:flutter/material.dart';
import 'package:flutter_portfolio/main.dart';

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
  _ImpactStat('1 Published', 'pub.dev Package', Icons.extension_outlined),
];

class ImpactStatsBar extends StatelessWidget {
  const ImpactStatsBar({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = MyApp.of(context).notifier.value == ThemeMode.dark;
    final isCompact = Responsive.isLargeMobile(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(1.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          colors: [Colors.pink, Colors.blue],
        ),
        boxShadow: [
          BoxShadow(
            color: (isDark ? Colors.pink : Colors.grey).withValues(alpha: 0.25),
            blurRadius: 14,
            offset: const Offset(-2, 0),
          ),
          BoxShadow(
            color: (isDark ? Colors.blue : Colors.grey).withValues(alpha: 0.25),
            blurRadius: 14,
            offset: const Offset(2, 0),
          ),
        ],
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isCompact ? defaultPadding : defaultPadding * 1.5,
          vertical: defaultPadding * 1.1,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.5),
          color: isDark ? Colors.black : Colors.white,
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth < 520
                ? 2
                : constraints.maxWidth < 860
                    ? 2
                    : 4;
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
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Colors.pink, Colors.blue],
                      ).createShader(bounds),
                      child: Icon(
                        stat.icon,
                        color: Colors.white,
                        size: isCompact ? 26 : 30,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShaderMask(
                            shaderCallback: (bounds) => const LinearGradient(
                              colors: [Colors.pink, Colors.cyanAccent],
                            ).createShader(bounds),
                            child: Text(
                              stat.value,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge!
                                  .copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                    fontSize: isCompact ? 18 : 22,
                                  ),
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
                              color: isDark ? Colors.grey[300] : Colors.black87,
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
      ),
    );
  }
}
