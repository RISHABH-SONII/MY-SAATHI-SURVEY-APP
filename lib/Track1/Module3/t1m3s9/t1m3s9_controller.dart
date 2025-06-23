import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m3s9Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  String screenQuestion =
      "If your friend was in this situation, what would you tell them?";
  TextEditingController answer1 = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService.logScreenEntry(
          userId!, "track-1", "module-3", "screen-9").then((ref) {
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
  //       "module-3",
  //       "screen-9",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
