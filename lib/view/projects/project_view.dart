import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/app_theme/app_theme.dart';
import 'package:flutter_portfolio/view%20model/getx_controllers/projects_controller.dart';
import 'package:flutter_portfolio/view/projects/components/title_text.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

import 'components/projects_grid.dart';

class ProjectsView extends StatelessWidget {
  ProjectsView({super.key});
  final controller = Get.put(ProjectController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TitleText(
            indexLabel: '01 / SELECTED WORK',
            prefix: 'Production apps &',
            title: 'case studies',
          ),
          const SizedBox(height: spaceMd),

          // Minimal hairline filter tabs with tabular counts & active underline
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: borderColor, width: 1),
              ),
            ),
            child: Obx(() {
              final selected = controller.selectedCategory.value;
              return Wrap(
                spacing: 24,
                runSpacing: 8,
                children: ProjectController.categories.map((category) {
                  final isActive = selected == category;
                  final count = controller.countForCategory(category);
                  return _FilterTab(
                    label: category,
                    count: count,
                    isActive: isActive,
                    onTap: () => controller.selectCategory(category),
                  );
                }).toList(),
              );
            }),
          ),

          // Hairline-separated asymmetrical case-study rows
          const ProjectGrid(),
        ],
      ),
    );
  }
}

class _FilterTab extends StatefulWidget {
  const _FilterTab({
    required this.label,
    required this.count,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_FilterTab> createState() => _FilterTabState();
}

class _FilterTabState extends State<_FilterTab> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final ink = isDark ? darkTextColor : lightTextColor;
    final muted = isDark ? bodyTextColor : lightMutedTextColor;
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
        child: Container(
          padding: const EdgeInsets.only(top: 4, bottom: 12),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: widget.isActive
                    ? accent
                    : (_focused
                        ? accent.withValues(alpha: 0.6)
                        : (_hovered
                            ? muted.withValues(alpha: 0.4)
                            : Colors.transparent)),
                width: widget.isActive ? 2 : 1.5,
              ),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                widget.label,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                      fontSize: 13.5,
                      fontWeight:
                          widget.isActive ? FontWeight.w600 : FontWeight.w500,
                      color: (widget.isActive || _hovered) ? ink : muted,
                    ),
              ),
              const SizedBox(width: 6),
              Text(
                '${widget.count}',
                style: monoStyle(
                  fontSize: 11,
                  color: widget.isActive ? accent : muted,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
