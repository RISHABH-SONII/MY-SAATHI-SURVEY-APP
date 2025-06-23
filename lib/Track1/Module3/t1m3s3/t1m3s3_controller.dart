import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m3s3Controller extends GetxController{
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  String screenQuestion = "Before we start, What’s the anxious or negative thought you’re dealing with right now? Or some  that you have identified and would like to challenge it?";
  TextEditingController userInput = TextEditingController();
  late DocumentReference? activityDocRef;


  @override
  void onInit() {
    super.onInit();
    if(userId != null){
      screenTimeService.logScreenEntry(userId!, "track-1", "module-3", "screen-3").then((ref) {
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
        singleAnswer: userInput.text,
      );
    }
    userInput.dispose();
    super.onClose();
  }
  // @override
  // void dispose() {
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //       userId!,
  //       "track-1",
  //       "module-3",
  //       "screen-3",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: userInput.text,
  //     );
  //   }
  //   userInput.dispose();
  //   super.dispose();
  // }
}