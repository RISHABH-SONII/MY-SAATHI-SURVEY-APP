import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m3s7Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  String screenQuestion =
      "When you're feeling painful emotions, it's often helpful to distract your mind with experiencing intense sensations that are not harmful for you. For instance, consider holding an ice cube for a few seconds or stepping outside into cool air. The idea is not to harm yourself, but to feel a sharp sensory change that breaks the cycle of escalating emotion. Check out the list for some ideas- you can also try something else that you think would work.";
  TextEditingController answer1 = TextEditingController();
  final List<String> sensoryActivities = [
    "Hold an ice cube",
    "Splash cold water on your face",
    "Take a brief cold shower",
    "Step outside for a brisk walk",
    "Sit in the sun",
    "Squeeze a stress ball",
    "Listen to intense, rhythmic music",
    "Chew on a sour candy",
    "Engage in quick physical movements (e.g., jumping jacks)",
    "Inhale a strong aroma",
    "Use a handheld massager on your skin",
    "Run your fingers over a textured surface (e.g., rough fabric or stone)",
    "Taste a slice of lemon or lime",
    "Perform rapid clapping or finger snapping",
    "Lightly tap your hand on a firm surface (e.g., a table)",
  ];
  // RxString selectedSensoryActivities = "".obs;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-3", "screen-7")
          .then((ref) {
        activityDocRef = ref;
      });
    }
  }

  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef:activityDocRef!,
        singleQuestion: screenQuestion,
        singleAnswer: answer1.text,
      );
    }
    answer1.dispose();
    super.onClose();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //       userId!,
  //       "track-3",
  //       "module-3",
  //       "screen-7",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }

// void addNewActivity(String newActivity) {
//   if (newActivity.isNotEmpty &&
//       !sensoryActivities.contains(newActivity.trim())) {
//     sensoryActivities.add(newActivity.trim());
//     selectedSensoryActivities.value = newActivity.trim();
//   }
// }
}
