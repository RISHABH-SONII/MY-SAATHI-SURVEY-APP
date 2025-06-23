import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m4s5Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  String screenQuestion =
      "Okay. You might have already made some evaluations of the things you just noticed. Instead of judging or labeling your emotions as “good” or “bad,” focus on describing them—because every core emotion serves a function.\n\nRather than using judgmental words like “terrible” or “great,” try to use neutral descriptors such as “uncomfortable,” “sensitive,” “tender,” “sharp,” or “soft.”\n\nEmotions are natural, healthy, and even beautiful; it’s an essential part of living- even if it is uncomfortable at times. Willingness isn’t about loving pain or wanting your life to be defined by intense emotions. It simply means saying, “This is what I’m experiencing right now, so I’m going to tune into it and feel it.”\n\nKnowing that, would you change anything in your description of those feelings?";
  TextEditingController answer1 = TextEditingController();
  late DocumentReference? activityDocRef;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-4", "screen-5")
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
  //       "screen-5",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
