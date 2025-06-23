import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T2m1s5Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  TextEditingController answer1 = TextEditingController();
  TextEditingController answer2 = TextEditingController();
  TextEditingController answer3 = TextEditingController();
  late DocumentReference? activityDocRef;

  final List<String> questions = [
    "What Happened?\nDescribe the event or trigger (e.g., ‘I failed the interview,’ 'i had a break up')",
    "How does that make you feel inside?\nList the symptoms you experienced. This might be your thoughts , feelings and how you felt physically. (e.g., sadness, anxiety, \"I will never amount to anything\", feeling pressure in your chest).",
    "What You Do (or Don’t Do)\nDescribe how you reacted or behaved (e.g., staying in bed, avoiding calls, isolating yourself). This can also include things that you wanted to do but didn’t do. ( e.g- i wanted to confront her, but i didn’t.)"
  ];

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-2", "module-1", "screen-5")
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
        answer3.text,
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
        answers: answerMap,
      );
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
  //       answer3.text,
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
  //         userId!, "track-2", "module-1", "screen-5",
  //         questions: questionMap, answers: answerMap);
  //   }
  // }
}
