import 'package:get/get.dart';
import 'package:research_app/dashboard_module/pages/goal_module/goals_screen_controller.dart';

class GoalsScreenBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GoalsScreenController());
  }
}
