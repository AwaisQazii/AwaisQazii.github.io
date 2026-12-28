import 'package:flutter_portfolio/model/project_model.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:flutter_portfolio/view%20model/getx_controllers/projects_controller.dart';
import 'package:flutter_portfolio/view/projects/components/project_deatail.dart';
import 'package:flutter_portfolio/view/projects/components/project_link.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class ProjectStack extends StatefulWidget {
  const ProjectStack({super.key, required this.index});

  final int index;

  @override
  State<ProjectStack> createState() => _ProjectStackState();
}

class _ProjectStackState extends State<ProjectStack> {
  final controller = Get.put(ProjectController());

  void _showProjectDialog(BuildContext context, Project project) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final accent = isDark ? accentPrimary : accentPrimaryLightMode;
    final surface = isDark ? darkColor : lightSecondarySurface;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
    final actionLabel = projectActionLabel(project.link);
    final platform = projectPlatformLabel(project.link);

    showDialog(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          elevation: 0,
          insetPadding: const EdgeInsets.all(spaceMd),
          child: SelectionArea(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: borderColor, width: 1),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 48,
                            width: 48,
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.white,
                              border: Border.all(color: borderColor),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: Image.asset(
                                project.image,
                                width: 36,
                                height: 36,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${project.category.toUpperCase()} · $platform · ${project.role.toUpperCase()}',
                                  style: monoStyle(
                                    color: accent,
                                    fontSize: 10.5,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  project.name,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall!
                                      .copyWith(color: ink, fontSize: 24),
                                ),
                              ],
                            ),
                          ),
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: IconButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              icon: Icon(Icons.close_rounded, color: muted),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: spaceSm),
                      Divider(color: borderColor, height: 1),
                      const SizedBox(height: spaceMd),

                      // Structured 3-part Case Study
                      if (project.problem.isNotEmpty)
                        _CaseStudyBlock(
                          label: '01 · PROBLEM / CONSTRAINT',
                          body: project.problem,
                        ),
                      if (project.decision.isNotEmpty)
                        _CaseStudyBlock(
                          label: '02 · KEY ENGINEERING DECISION',
                          body: project.decision,
                        ),
                      if (project.outcome.isNotEmpty)
                        _CaseStudyBlock(
                          label: '03 · OUTCOME',
                          body: project.outcome,
                        ),

                      // App description below
                      _CaseStudyBlock(
                        label: 'ABOUT THE PRODUCT',
                        body: project.description,
                        mutedBody: true,
                      ),

                      const SizedBox(height: spaceXs),
                      Text(
                        project.tags.join('  ·  '),
                        style: monoStyle(color: muted, fontSize: 11.5),
                      ),
                      const SizedBox(height: spaceMd),
                      Divider(color: borderColor, height: 1),
                      const SizedBox(height: spaceSm),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: TextButton(
                              onPressed: () =>
                                  Navigator.of(dialogContext).pop(),
                              child: Text(
                                'Close',
                                style: Theme.of(context)
                                    .textTheme
                                    .labelLarge!
                                    .copyWith(color: muted),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          MouseRegion(
                            cursor: SystemMouseCursors.click,
                            child: ElevatedButton.icon(
                              onPressed: () =>
                                  launchUrl(Uri.parse(project.link)),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ink,
                                foregroundColor:
                                    isDark ? bgColor : primaryColor,
                                elevation: 0,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 18,
                                  vertical: 12,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              iconAlignment: IconAlignment.end,
                              icon: const Icon(
                                Icons.arrow_outward_rounded,
                                size: 15,
                              ),
                              label: Text(
                                actionLabel,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final hoverTint = isDark ? darkColor : lightSurfaceColor;

    return MouseRegion(
      onEnter: (_) => controller.onHover(widget.index, true),
      onExit: (_) => controller.onHover(widget.index, false),
      child: Obx(() {
        final isHovered = controller.hovers[widget.index];
        return AnimatedContainer(
          duration: motionDuration(context, 160),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 28),
          decoration: BoxDecoration(
            color: isHovered ? hoverTint : Colors.transparent,
          ),
          child: ProjectDetail(
            index: widget.index,
            isHovered: isHovered,
            onOpenCaseStudy: () =>
                _showProjectDialog(context, projectList[widget.index]),
          ),
        );
      }),
    );
  }
}

class _CaseStudyBlock extends StatelessWidget {
  const _CaseStudyBlock({
    required this.label,
    required this.body,
    this.mutedBody = false,
  });

  final String label;
  final String body;
  final bool mutedBody;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;

    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: monoStyle(
              color: muted,
              fontSize: 10.5,
              letterSpacing: 0.7,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: mutedBody ? muted : ink,
                  fontSize: mutedBody ? 13.5 : 14.5,
                  height: 1.6,
                ),
          ),
        ],
      ),
    );
  }
}
