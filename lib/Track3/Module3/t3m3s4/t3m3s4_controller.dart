import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m3s4Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  final List<String> questions = [
    "When emotions are overwhelming, our minds often slip into black-and-white thinking. You might find yourself saying, ‘My life is so bad right now’ or ‘I’ll never get out of this depression.’ Reframing means looking for those shades of grey—finding a silver lining or questioning whether things are as extreme as they seem.\n\nTake a moment to write down one distressing situation you have been struggling with.",
    "Now, try to reframe it by finding a more balanced perspective. This is not meant to invalidate your hardships, just to help you think in a more realistic way.",
  ];
  TextEditingController answer1 = TextEditingController();
  TextEditingController answer2 = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-3", "screen-4")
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
        activityDocRef:activityDocRef!,
        questions: questionMap,
        answers: answerMap,
      );
    }
    answer1.dispose();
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
  //       userId!,
  //       "track-3",
  //       "module-3",
  //       "screen-4",
  //       questions: questionMap,
  //       answers: answerMap,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
