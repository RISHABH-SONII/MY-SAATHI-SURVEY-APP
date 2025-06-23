import 'package:get/get.dart';
import 'package:research_app/dashboard_module/pages/journaling_module/journaling_controller.dart';

class JournalingBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => JournalingController());
  }
}
