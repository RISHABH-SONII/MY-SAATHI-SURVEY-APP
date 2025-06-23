import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m5s5Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  String screenQuestion =
      "Think of any situation where you can feel this critic in your head a lot more. These are usually new situations where you are trying to go out of your comfort zone, trying to do new things, taking on something stressful. What are the things that it keeps saying to you?";
  TextEditingController answer1 = TextEditingController();
  late DocumentReference? activityDocRef;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-1", "module-5", "screen-5")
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
  //       "track-1",
  //       "module-5",
  //       "screen-5",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
