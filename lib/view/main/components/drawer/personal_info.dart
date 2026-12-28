import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

import 'header_info.dart';

class PersonalInfo extends StatelessWidget {
  const PersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'DETAILS',
          style: monoStyle(color: muted, fontSize: 10.5),
        ),
        const SizedBox(height: spaceXs),
        const AreaInfoText(title: 'Phone', text: '+92 318 0215289'),
        const AreaInfoText(title: 'Email', text: 'awaisqazi6391@gmail.com'),
        const AreaInfoText(title: 'LinkedIn', text: 'in/awais-qazii'),
        const AreaInfoText(title: 'GitHub', text: '@AwaisQazii'),
      ],
    );
  }
}
