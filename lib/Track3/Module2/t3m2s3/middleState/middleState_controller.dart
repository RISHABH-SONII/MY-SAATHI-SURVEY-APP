import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class MiddleStateController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  String screenQuestion = "It looks like you’re in a good place right now! Since you’re feeling pretty good,  we should keep the train going. Jot down one small habit you’ll do today or tomorrow to reinforce this. Can be anything that makes you feel good ( This doesn't include temporary feel -good activities like scrolling on socials.)";
  TextEditingController answer1 = TextEditingController();
  late DocumentReference? activityDocRef;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(
              userId!, "track-3", "module-2", "screen-3(middleState)")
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
    super.onClose();
  }

  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenEntry(
  //         userId!, "track-3", "module-1", "screen-3(middleState)");
  //   }
  // }
}
