import 'package:get/get.dart';
import 'package:research_app/components/worksheets/time_management/timeManagement_controller.dart';

class TimeManagementBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => TimeManagementController());
  }
}