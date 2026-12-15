import 'package:flutter/material.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../model/project_model.dart';

class ProjectLinks extends StatelessWidget {
  final int index;

  const ProjectLinks({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        const Spacer(),
        TextButton.icon(
          onPressed: () {
            launchUrl(Uri.parse(projectList[index].link));
          },
          iconAlignment: IconAlignment.end,
          icon: Icon(
            Icons.arrow_outward_rounded,
            size: 14,
            color: isDark ? accentSecondary : accentPrimary,
          ),
          label: Text(
            'Explore',
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: isDark ? accentSecondary : accentPrimary,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
