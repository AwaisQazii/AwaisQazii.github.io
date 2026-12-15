import 'package:flutter/material.dart';
import 'package:flutter_portfolio/main.dart';
import 'package:flutter_portfolio/view/projects/components/project_info.dart';
import 'package:get/get.dart';

import '../../../model/project_model.dart';
import '../../../res/constants.dart';
import '../../../view model/getx_controllers/projects_controller.dart';

class ProjectGrid extends StatelessWidget {
  final int crossAxisCount;
  final double ratio;

  ProjectGrid({super.key, this.crossAxisCount = 3, this.ratio = 1.3});

  final controller = Get.put(ProjectController());

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      builder: (context, value, child) {
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 30),
          itemCount: projectList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount, childAspectRatio: ratio),
          itemBuilder: (context, index) {
            return Obx(() {
              final isDark =
                  MyApp.of(context).notifier.value == ThemeMode.dark;
              final isHovered = controller.hovers[index];
              return AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                transform: Matrix4.translationValues(0, isHovered ? -5 : 0, 0),
                margin: const EdgeInsets.symmetric(
                    vertical: defaultPadding * 0.75,
                    horizontal: defaultPadding * 0.75),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isHovered
                        ? accentSecondary.withValues(alpha: 0.75)
                        : (isDark ? darkBorderColor : lightBorderColor),
                    width: isHovered ? 1.3 : 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: (isDark ? accentPrimary : Colors.black).withValues(
                          alpha: isHovered
                              ? (isDark ? 0.25 : 0.08)
                              : (isDark ? 0.08 : 0.03)),
                      offset: const Offset(0, 6),
                      blurRadius: isHovered ? 24 : 12,
                    ),
                  ],
                ),
                child: ProjectStack(index: index),
              );
            });
          },
        );
      },
      valueListenable: MyApp.of(context).notifier,
    );
  }
}
