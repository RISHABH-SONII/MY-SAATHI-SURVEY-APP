import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m4s9Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  String screenQuestion =
      "You might notice now that yes- while it hurts or is uncomfortable, but it's not doing any permanent damage to you. It's maybe not THAT scary.\n\nWhen you allow that access, saying,\n\n“Yes, this is uncomfortable, but you can’t harm me or destroy me..”\n\nThen suddenly that tight grip, that conflict with your feelings, loses its power over you. It gives way to finally be kind and compassionate to yourself.\n\nDo you feel that it's possible to be kind yourself- someone who's being challenged and yet learning so much?";
  TextEditingController answer1 = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-4", "screen-9")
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
  //       "module-4",
  //       "screen-9",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
