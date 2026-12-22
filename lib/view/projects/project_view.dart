import 'package:material_ui/material_ui.dart';
import 'package:flutter_portfolio/res/constants.dart';
import 'package:flutter_portfolio/view%20model/getx_controllers/projects_controller.dart';
import 'package:flutter_portfolio/view%20model/responsive.dart';
import 'package:flutter_portfolio/view/projects/components/title_text.dart';
import 'package:get/get.dart';
import 'components/projects_grid.dart';

class ProjectsView extends StatelessWidget {
  ProjectsView({super.key});
  final controller = Get.put(ProjectController());

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final emerald = isDark ? accentPrimary : accentPrimaryLightMode;
    final borderColor = isDark ? darkBorderColor : lightBorderColor;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: defaultPadding * 2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (Responsive.isLargeMobile(context))
            const SizedBox(
              height: defaultPadding,
            ),
          const TitleText(prefix: 'Latest', title: 'Projects'),
          const SizedBox(
            height: defaultPadding,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: defaultPadding),
            child: Center(
              child: Obx(() {
                final selected = controller.selectedCategory.value;
                return Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 10,
                  runSpacing: 10,
                  children: ProjectController.categories.map((category) {
                    final isActive = selected == category;
                    final count = controller.countForCategory(category);
                    return InkWell(
                      onTap: () => controller.selectCategory(category),
                      borderRadius: BorderRadius.circular(24),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: isActive
                              ? emerald
                              : (isDark ? darkColor : lightSurfaceColor),
                          border: Border.all(
                            color: isActive ? emerald : borderColor,
                            width: 1,
                          ),
                          boxShadow: isActive
                              ? [
                                  BoxShadow(
                                    color: emerald.withValues(
                                        alpha: isDark ? 0.3 : 0.2),
                                    blurRadius: 12,
                                    offset: const Offset(0, 4),
                                  ),
                                ]
                              : [],
                        ),
                        child: Text(
                          '$category ($count)',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight:
                                isActive ? FontWeight.w700 : FontWeight.w600,
                            color: isActive
                                ? Colors.white
                                : (isDark
                                    ? bodyTextColor
                                    : lightMutedTextColor),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                );
              }),
            ),
          ),
          const SizedBox(
            height: defaultPadding * 1.25,
          ),
          Responsive(
            desktop: ProjectGrid(crossAxisCount: 3),
            extraLargeScreen: ProjectGrid(crossAxisCount: 4),
            largeMobile: ProjectGrid(crossAxisCount: 1, ratio: 1.8),
            mobile: ProjectGrid(crossAxisCount: 1, ratio: 1.5),
            tablet: ProjectGrid(ratio: 1.4, crossAxisCount: 2),
          ),
        ],
      ),
    );
  }
}
