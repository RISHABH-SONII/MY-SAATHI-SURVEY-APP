import 'package:get/get.dart';
import 'package:research_app/dashboard_module/pages/mood_tracker/moodTrackerPage/moodTracker_controller.dart';

class MoodTrackerBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => MoodTrackerController());
  }
}