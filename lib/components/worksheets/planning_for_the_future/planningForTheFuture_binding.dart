import 'package:get/get.dart';
import 'package:research_app/components/worksheets/planning_for_the_future/planningForTheFuture_controller.dart';

class PlanningForTheFutureBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => PlanningForTheFutureController());
  }
}