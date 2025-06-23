import 'package:get/get.dart';
import 'package:research_app/dashboard_module/pages/mood_tracker/moodTrackerQuestions/moodTrackerQuestions_controller.dart';

class MoodTrackerQuestionsBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => MoodTrackerQuestionsController());
  }
}