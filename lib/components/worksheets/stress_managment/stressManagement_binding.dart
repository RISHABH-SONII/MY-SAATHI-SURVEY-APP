import 'package:get/get.dart';
import 'package:research_app/components/worksheets/stress_managment/stressManagement_controller.dart';

class StressManagementBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => StressManagementController());
  }
}