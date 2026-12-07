import 'package:flutter_portfolio/model/project_model.dart';
import 'package:get/get.dart';

class ProjectController extends GetxController {
  RxList<bool> hovers = List.generate(projectList.length, (_) => false).obs;

  void onHover(int index, bool value) {
    hovers[index] = value;
  }
}
