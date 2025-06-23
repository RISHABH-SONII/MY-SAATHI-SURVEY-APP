import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/routes/appPages.dart';

import '../model/question_model.dart';

class QuizController extends GetxController{
  var currentIndex = 0.obs;
  // Inside QuizController
  List<int> selectedOptionIndices = List.filled(6, -1); // One per question

  PageController pageController = PageController();
  List<Question> questions = [
    Question("I have not been able to stop or control worrying.", [
      "a) I have not been dealing with this.",
      "b) Sometimes I feel this, but I am able to break through it.",
      "c) I have been 50-50 on this.",
      "d) I have been feeling like this and it’s been interfering in my life.",
      "e) I am feeling like this most of the time and it’s difficult to function.",
    ], 0),
    Question("I have been feeling down, depressed or hopeless.", [
      "a) I have not been dealing with this.",
      "b) Sometimes I feel this, but I am able to break through it.",
      "c) I have been 50-50 on this.",
      "d) I have been feeling like this and it’s been interfering in my life.",
      "e) I am feeling like this most of the time and it’s difficult to function."
    ], 1),
    Question("I have been feeling nervous, anxious or on edge.", [
      "a) I have not been dealing with this.",
      "b) Sometimes I feel this, but I am able to break through it.",
      "c) I have been 50-50 on this.",
      "d) I have been feeling like this and it’s been interfering in my life.",
      "e) I am feeling like this most of the time and it’s difficult to function."
    ], 1),
    Question("I have been controlling my emotions by not expressing them in response to stress.", [
      "a) I have not been dealing with this.",
      "b) Sometimes I feel this, but I am able to break through it.",
      "c) I have been 50-50 on this.",
      "d) I have been feeling like this and it’s been interfering in my life.",
      "e) I am feeling like this most of the time and it’s difficult to function."
    ], 0),
    Question("I feel like i’m overreacting to my problems (e.g- getting angry and taking it out on someone unrelated)", [
      "a) I have not been dealing with this.",
      "b) Sometimes I feel this, but I am able to break through it.",
      "c) I have been 50-50 on this.",
      "d) I have been feeling like this and it’s been interfering in my life.",
      "e) I am feeling like this most of the time and it’s difficult to function."
    ], 0),
    Question("Currently, I have little interest or pleasure in doing things i liked doing.", [
      "a) I have not been dealing with this.",
      "b) Sometimes I feel this, but I am able to break through it.",
      "c) I have been 50-50 on this.",
      "d) I have been feeling like this and it’s been interfering in my life.",
      "e) I am feeling like this most of the time and it’s difficult to function."
    ], 0),
  ];

  void checkAnswer() {
    if (currentIndex.value < questions.length - 1) {
      currentIndex.value++;
      pageController.jumpToPage(currentIndex.value);
    }
    else{
      final result = calculateTrackPercentages();
      Get.offNamed(Routes.trackPercentIndicatorPage, arguments: result);
      // Get.offNamed(Routes.trackPercentIndicatorPage);
    }
  }

  Map<String, double> calculateTrackPercentages() {
    int getScore(int index) {
      return index >= 0 && index <= 4 ? index : 0; // default 0 for safety
    }

    int managingWorry = getScore(selectedOptionIndices[0]) + getScore(selectedOptionIndices[2]);
    int overcomingNegativity = getScore(selectedOptionIndices[1]) + getScore(selectedOptionIndices[5]);
    int masteringEmotions = getScore(selectedOptionIndices[3]) + getScore(selectedOptionIndices[4]);

    return {
      'Managing Worry': (managingWorry / 8) * 100,
      'Overcoming Negativity': (overcomingNegativity / 8) * 100,
      'Mastering Emotions': (masteringEmotions / 8) * 100,
    };
  }

}




