import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m3s6Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  TextEditingController answer1 = TextEditingController();
  TextEditingController answer2 = TextEditingController();
  late DocumentReference? activityDocRef;

  final List<String> questions = [
    "What is the evidence supporting this thought?",
    "What is the evidence against this thought?",
  ];

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-1", "module-3", "screen-6")
          .then((ref) {
        activityDocRef = ref;
      });
    }
  }

  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      List<String> collectedAnswers = [
        answer1.text,
        answer2.text,
      ];
      Map<int, String> questionMap = {};
      Map<int, String> answerMap = {};

      for (int i = 0; i < questions.length; i++) {
        questionMap[i + 1] = questions[i];
        answerMap[i + 1] =
            i < collectedAnswers.length ? collectedAnswers[i] : "";
      }
      screenTimeService.logScreenExit(
          activityDocRef: activityDocRef!,
          questions: questionMap,
          answers: answerMap);
    }
    super.onClose();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     List<String> collectedAnswers = [
  //       answer1.text,
  //       answer2.text,
  //     ];
  //     Map<int, String> questionMap = {};
  //     Map<int, String> answerMap = {};
  //
  //     for (int i = 0; i < questions.length; i++) {
  //       questionMap[i + 1] = questions[i];
  //       answerMap[i + 1] =
  //           i < collectedAnswers.length ? collectedAnswers[i] : "";
  //     }
  //     screenTimeService.logScreenExit(
  //         userId!, "track-1", "module-3", "screen-6",
  //         questions: questionMap, answers: answerMap);
  //   }
  // }
}
