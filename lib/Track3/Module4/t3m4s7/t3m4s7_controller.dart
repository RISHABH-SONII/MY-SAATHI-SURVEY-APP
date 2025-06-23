import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m4s7Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  String screenQuestion =
      "Let’s get curious about these emotions that are now present with you. Ask yourself: ‘What is this emotion trying to tell me?’ \"Where on my body I am feeling this?\"\n\nBe open and empathetic to it. For instance, you might say, ‘Hello, anxiety, what do you need from me today?\n\n*Note: This isn't about the why the emotion is there- overanalyzing our emotions is another form of avoiding feeling it.";
  TextEditingController answer1 = TextEditingController();
  late DocumentReference? activityDocRef;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-4", "screen-7")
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
  //       "screen-7",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
