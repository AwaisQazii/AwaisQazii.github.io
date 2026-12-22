import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/view/projects/components/project_info.dart';
import 'package:get/get.dart';

import '../../../res/constants.dart';
import '../../../view model/getx_controllers/projects_controller.dart';

class ProjectGrid extends StatelessWidget {
  final int crossAxisCount;
  final double ratio;

  ProjectGrid({super.key, this.crossAxisCount = 3, this.ratio = 1.3});

  final controller = Get.put(ProjectController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final emerald = isDark ? accentPrimary : accentPrimaryLightMode;

    return Obx(() {
      final indices = controller.filteredIndices;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: defaultPadding * 1.5),
        itemCount: indices.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: defaultPadding,
          crossAxisSpacing: defaultPadding,
          mainAxisExtent: 420,
        ),
        itemBuilder: (context, gridIndex) {
          final projectIndex = indices[gridIndex];
          return Obx(() {
            final isHovered = controller.hovers[projectIndex];
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              transform: Matrix4.translationValues(0, isHovered ? -6 : 0, 0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isHovered
                      ? emerald.withValues(alpha: 0.85)
                      : (isDark ? darkBorderColor : lightBorderColor),
                  width: isHovered ? 1.3 : 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (isDark ? emerald : Colors.black).withValues(
                      alpha: isHovered
                          ? (isDark ? 0.22 : 0.09)
                          : (isDark ? 0.06 : 0.04),
                    ),
                    offset: const Offset(0, 8),
                    blurRadius: isHovered ? 24 : 12,
                  ),
                ],
              ),
              child: ProjectStack(index: projectIndex),
            );
          });
        },
      );
    });
  }
}
