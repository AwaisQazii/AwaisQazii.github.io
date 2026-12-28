import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class _SkillGroup {
  final String label;
  final List<String> items;

  const _SkillGroup(this.label, this.items);
}

const List<_SkillGroup> _skillGroups = [
  _SkillGroup(
    'MOBILE & WEB',
    ['Flutter', 'Dart', 'React Native', 'GetX', 'Riverpod', 'BLoC', 'SQLite'],
  ),
  _SkillGroup(
    'APIS & INTEGRATIONS',
    ['REST APIs', 'Firebase', 'Payment Gateways', 'WebViews', 'Deep Linking'],
  ),
  _SkillGroup(
    'RELEASE & SECURITY',
    ['Shorebird', 'Fastlane', 'SBP Compliance', 'VAPT Hardening', 'Store Releases'],
  ),
];

class MySKills extends StatelessWidget {
  const MySKills({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final ink = isDark ? darkTextColor : lightTextColor;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final group in _skillGroups) ...[
          Text(
            group.label,
            style: monoStyle(color: muted, fontSize: 10.5),
          ),
          const SizedBox(height: spaceXs),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: group.items
                .map(
                  (item) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: borderColor),
                    ),
                    child: Text(
                      item,
                      style: monoStyle(color: ink, fontSize: 11),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: spaceSm),
        ],
      ],
    );
  }
}
