import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/view/projects/components/project_link.dart';

import '../../../model/project_model.dart';
import '../../../res/constants.dart';

class _PlatformMeta {
  final IconData icon;
  final String label;

  const _PlatformMeta(this.icon, this.label);
}

_PlatformMeta _platformForLink(String link) {
  final lower = link.toLowerCase();
  if (lower.contains('play.google.com')) {
    return const _PlatformMeta(Icons.shop_rounded, 'Google Play');
  }
  if (lower.contains('pub.dev')) {
    return const _PlatformMeta(Icons.extension_outlined, 'pub.dev');
  }
  if (lower.contains('github.com')) {
    return const _PlatformMeta(Icons.code_rounded, 'GitHub');
  }
  return const _PlatformMeta(Icons.work_outline_rounded, 'Enterprise');
}

class ProjectDetail extends StatelessWidget {
  final int index;

  const ProjectDetail({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final emerald = isDark ? accentPrimary : accentPrimaryLightMode;
    final project = projectList[index];
    final platform = _platformForLink(project.link);
    final borderColor = isDark ? darkBorderColor : lightBorderColor;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top visual showcase banner
        Container(
          height: 112,
          width: double.infinity,
          decoration: BoxDecoration(
            color: isDark ? secondaryColor : lightSecondarySurface,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(18.5),
            ),
            border: Border(
              bottom: BorderSide(color: borderColor, width: 1),
            ),
          ),
          child: Stack(
            children: [
              // Centered elevated logo frame
              Center(
                child: Container(
                  height: 64,
                  width: 64,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Colors.white,
                    border: Border.all(color: borderColor),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withValues(alpha: isDark ? 0.28 : 0.08),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      project.image,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
              // Top-left platform pill
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: (isDark ? bgColor : lightSurfaceColor)
                        .withValues(alpha: 0.9),
                    border: Border.all(color: borderColor),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        platform.icon,
                        size: 12,
                        color: isDark ? bodyTextColor : lightMutedTextColor,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        platform.label,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: isDark ? bodyTextColor : lightMutedTextColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Top-right category badge
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: emerald.withValues(alpha: isDark ? 0.14 : 0.1),
                    border: Border.all(
                      color: emerald.withValues(alpha: 0.35),
                    ),
                  ),
                  child: Text(
                    project.category,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                      color: emerald,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Card body
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.name,
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: isDark ? darkTextColor : lightTextColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                      ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (project.contribution != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: emerald.withValues(alpha: isDark ? 0.10 : 0.07),
                      border: Border.all(
                        color: emerald.withValues(alpha: 0.28),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.verified_outlined,
                              size: 12,
                              color: emerald,
                            ),
                            const SizedBox(width: 5),
                            Text(
                              'MY CONTRIBUTION',
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                                color: emerald,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          project.contribution!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.45,
                            fontWeight: FontWeight.w500,
                            color: isDark ? darkTextColor : lightTextColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Expanded(
                  child: Text(
                    project.description,
                    style: TextStyle(
                      color: isDark ? bodyTextColor : lightMutedTextColor,
                      height: 1.5,
                      fontSize: 12.5,
                    ),
                    maxLines: project.contribution != null ? 3 : 5,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: project.tags
                      .map(
                        (tag) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: isDark ? bgColor : primaryColor,
                            border: Border.all(color: borderColor),
                          ),
                          child: Text(
                            tag,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: FontWeight.w600,
                              color:
                                  isDark ? bodyTextColor : lightMutedTextColor,
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 12),
                Divider(height: 1, color: borderColor),
                const SizedBox(height: 8),
                ProjectLinks(index: index),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
