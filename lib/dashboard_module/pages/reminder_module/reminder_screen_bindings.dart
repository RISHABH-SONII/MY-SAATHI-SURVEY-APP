import 'package:get/get.dart';
import 'package:research_app/dashboard_module/pages/reminder_module/reminder_screen_controller.dart';

class ReminderScreenBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>ReminderScreenController());
  }
}