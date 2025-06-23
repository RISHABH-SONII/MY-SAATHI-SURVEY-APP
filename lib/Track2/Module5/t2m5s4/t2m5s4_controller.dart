import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T2m5s4Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  String screenQuestion =
      "Now, let's start solving this. First step is to understand all the facts about the situation. Write about all the facts you know about this particular problem. You might find out you may even need more information to actually be sure if it's even a problem or not.";
  TextEditingController answer1 = TextEditingController();
  late DocumentReference? activityDocRef;


  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-2", "module-5", "screen-4")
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
  //       "track-2",
  //       "module-5",
  //       "screen-4",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
