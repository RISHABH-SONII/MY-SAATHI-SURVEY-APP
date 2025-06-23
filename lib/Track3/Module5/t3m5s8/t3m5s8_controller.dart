import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m5s8Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;
  final List<String> questions = [
    "Write about anything uncomfortable or distressing ( even boredom or disconnection) you felt during the meditation. List every feeling you detect (e.g., sad, ashamed, frightened, stressed).  Where in your body do you feel those emotions?",
    "Write down how your experience was connected to the larger human experience. Suppose your friend has just gone through the same thing you have. How would you make them feel that you are by their side?",
    "Now, write a short letter ( 3-4 lines) to yourself using a gentle tone that addresses and accepts these emotions.",
  ];
  TextEditingController answer1 = TextEditingController();
  TextEditingController answer2 = TextEditingController();
  TextEditingController answer3 = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-5", "screen-8")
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
        activityDocRef:activityDocRef!,
        questions: questionMap,
        answers: answerMap,
      );
    }
    answer1.dispose();
    answer2.dispose();
    answer3.dispose();
    super.onClose();
  }

}
