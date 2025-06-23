import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m4s3Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  String screenQuestion =
      "But as you can imagine, when we just HAVE to face that situation, the anxiety becomes worse because we have repeatedly avoided it this whole time.\nTo deal with this, let's start with identifying some situations you have been avoiding. Can you think of some situations you’ve been avoiding recently because it makes you anxious?";
  TextEditingController answer1 = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService.logScreenEntry(
          userId!, "track-1", "module-4", "screen-3").then((ref) {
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
  //       "module-4",
  //       "screen-3",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
