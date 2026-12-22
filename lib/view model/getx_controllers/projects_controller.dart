import 'package:flutter_portfolio/model/project_model.dart';
import 'package:get/get.dart';

class ProjectController extends GetxController {
  static const List<String> categories = [
    'All',
    'FinTech',
    'Enterprise',
    'IoT & AI',
    'Open Source',
  ];

  final RxString selectedCategory = 'All'.obs;

  RxList<bool> hovers = List.generate(projectList.length, (_) => false).obs;

  void onHover(int index, bool value) {
    hovers[index] = value;
  }

  bool matchesCategory(Project project, String filter) {
    switch (filter) {
      case 'All':
        return true;
      case 'FinTech':
        return project.category == 'FinTech';
      case 'Enterprise':
        return project.category == 'Enterprise' ||
            project.category == 'Loyalty' ||
            project.category == 'HealthTech';
      case 'IoT & AI':
        return project.category == 'IoT' || project.category == 'AI / OCR';
      case 'Open Source':
        return project.category == 'Open Source';
      default:
        return true;
    }
  }

  List<int> get filteredIndices {
    final filter = selectedCategory.value;
    return [
      for (int i = 0; i < projectList.length; i++)
        if (matchesCategory(projectList[i], filter)) i,
    ];
  }

  int countForCategory(String filter) {
    int count = 0;
    for (final project in projectList) {
      if (matchesCategory(project, filter)) count++;
    }
    return count;
  }

  void selectCategory(String category) {
    selectedCategory.value = category;
    for (int i = 0; i < hovers.length; i++) {
      hovers[i] = false;
    }
  }
}
