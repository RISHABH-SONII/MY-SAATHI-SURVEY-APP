import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m2s4Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  String screenQuestion =
      "Alright! No matter where you scored just now—hypoarousal, comfort zone, or hyperarousal—it’s important to start noticing the signs your body and mind send when you’re leaving your ‘just-right’ zone.\n\nThink of a situation where you know it becomes difficult to deal with stress for you. Try identifying how you respond to that which indicates you are leaving that optimal zone. Below are some common signs- You can write your own.";
  TextEditingController answer1 = TextEditingController();
  late DocumentReference? activityDocRef;

  final List<String> hyperarousal = [
    "Agitation/irritability",
    "Heightened anxiety or panic",
    "Racing heart/palpitations",
    "Tense, tight muscles",
    "Hyper‑vigilance/startle response",
    "Dilated pupils",
    "Sweating/feeling hot",
    "Rapid, shallow breathing",
  ];

  final List<String> hypoarousal = [
    "Emotional numbness/blankness",
    "Collapsing posture/feeling faint",
    "Dissociation/“checking out”",
    "Very low energy, fatigue",
    "Sense of shutdown/immobility",
    "Slowed heart rate",
    "Flat facial affect/monotone voice",
    "Depressive mood, hopelessness",
    "Digestive slowdown/nausea",
    "Slow, minimal breathing",
  ];

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-2", "screen-4")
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
}
