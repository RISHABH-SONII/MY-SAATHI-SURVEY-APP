import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class MoodTrackerQuestionsController extends GetxController {
  Map<String, dynamic>? moodData;
  List<Map<String, dynamic>>? relatedQuestions = [];
  List<TextEditingController> answerControllers = [];

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      moodData = Get.arguments['mood'];
      relatedQuestions = List<Map<String, dynamic>>.from(Get.arguments['questions'] ?? []);
      // Initialize TextEditingControllers based on the number of questions
      answerControllers = List.generate(
        relatedQuestions?.length ?? 0,
            (index) => TextEditingController(),
      );
    }
  }

  @override
  void onClose() {
    for (var controller in answerControllers) {
      controller.dispose();
    }
    super.onClose();
  }
}
