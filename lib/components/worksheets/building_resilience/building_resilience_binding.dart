import 'package:get/get.dart';
import 'package:research_app/components/worksheets/building_resilience/building_resilience_controller.dart';

class BuildingResilienceBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => BuildingResilienceController());
  }
}