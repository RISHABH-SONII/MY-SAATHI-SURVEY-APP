import 'package:get/get.dart';
import 'package:research_app/dashboard_module/dashboard_controller.dart';

class DashboardBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => DashboardController());
  }
}