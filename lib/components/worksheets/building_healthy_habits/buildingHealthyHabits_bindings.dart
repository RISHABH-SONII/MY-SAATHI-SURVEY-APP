import 'package:get/get.dart';
import 'package:research_app/components/worksheets/building_healthy_habits/buildingHealthyHabits_controller.dart';

class BuildingHealthyHabitsBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => BuildingHealthyHabitsController());
  }
}