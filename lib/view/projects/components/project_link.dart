import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../model/project_model.dart';

String projectActionLabel(String link) {
  final lower = link.toLowerCase();
  if (lower.contains('play.google.com')) return 'Play Store';
  if (lower.contains('pub.dev')) return 'pub.dev';
  if (lower.contains('github.com')) return 'GitHub';
  return 'Explore';
}

class ProjectLinks extends StatelessWidget {
  final int index;

  const ProjectLinks({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final emerald = isDark ? accentPrimary : accentPrimaryLightMode;
    final project = projectList[index];
    final actionLabel = projectActionLabel(project.link);

    return Row(
      children: [
        Text(
          'View Details',
          style: TextStyle(
            color: isDark ? bodyTextColor : lightMutedTextColor,
            fontSize: 11.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        const Spacer(),
        TextButton.icon(
          onPressed: () {
            launchUrl(Uri.parse(project.link));
          },
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          iconAlignment: IconAlignment.end,
          icon: Icon(
            Icons.arrow_outward_rounded,
            size: 14,
            color: emerald,
          ),
          label: Text(
            actionLabel,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: emerald,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }
}
