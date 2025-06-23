import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m2s8Controller extends GetxController {
  // String? userId = FirebaseAuth.instance.currentUser?.uid;
  // final ScreenTimeService screenTimeService = ScreenTimeService();
  // String screenQuestion =
  //     "Do you think these strengths of yours can be used with a current stressful issue of yours? Even if not directly, there can be other ways to implement a certain skillset. Be creative!";
  // TextEditingController answer1 = TextEditingController();
  // late DocumentReference? activityDocRef;
  //
  // @override
  // void onInit() {
  //   super.onInit();
  //   if (userId != null) {
  //     screenTimeService
  //         .logScreenEntry(userId!, "track-3", "module-2", "screen-8")
  //         .then((ref) {
  //       activityDocRef = ref;
  //     });
  //   }
  // }
  //
  // @override
  // void onClose() {
  //   if (userId != null && activityDocRef != null) {
  //     screenTimeService.logScreenExit(
  //       activityDocRef:activityDocRef!,
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  //   super.onClose();
  // }

  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //       userId!,
  //       "track-3",
  //       "module-2",
  //       "screen-8",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
