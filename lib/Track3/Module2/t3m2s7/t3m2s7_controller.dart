import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m2s7Controller extends GetxController {
  // String? userId = FirebaseAuth.instance.currentUser?.uid;
  // final ScreenTimeService screenTimeService = ScreenTimeService();
  // String screenQuestion =
  //     "Let's ask you a small question. Think back to a situation where you handled things quite well in the face of stress. And yes, some of you may think if you did good ultimately the situation wasn't that stressful- it's not like that! You managed your stress and simply came on top. Tell us what strengths of yours did you use to do so?";
  // TextEditingController answer1 = TextEditingController();
  // late DocumentReference? activityDocRef;
  //
  // @override
  // void onInit() {
  //   super.onInit();
  //   if (userId != null) {
  //     screenTimeService
  //         .logScreenEntry(userId!, "track-3", "module-2", "screen-7")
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
  //       "screen-7",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
