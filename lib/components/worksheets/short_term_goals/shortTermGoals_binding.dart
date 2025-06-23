import 'package:get/get.dart';
import 'package:research_app/components/worksheets/short_term_goals/shortTermGoals_controller.dart';

class ShortTermGoalsBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ShortTermGoalsController());
  }
}