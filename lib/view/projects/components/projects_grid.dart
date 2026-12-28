import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/getx_controllers/projects_controller.dart';
import 'package:flutter_portfolio/view/projects/components/project_info.dart';
import 'package:get/get.dart';
import 'package:material_ui/material_ui.dart';

class ProjectGrid extends StatelessWidget {
  const ProjectGrid({super.key, this.crossAxisCount = 1, this.ratio = 1.0});

  final int crossAxisCount;
  final double ratio;

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProjectController());
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;

    return Obx(() {
      final indices = controller.filteredIndices;
      return Column(
        children: [
          for (int i = 0; i < indices.length; i++) ...[
            ProjectStack(index: indices[i]),
            Divider(color: borderColor, height: 1),
          ],
        ],
      );
    });
  }
}
