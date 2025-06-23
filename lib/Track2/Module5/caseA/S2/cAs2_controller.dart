import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class CaS2Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;
  final RxSet<int> selectedIndices = <int>{}.obs;
  final String screenQuestion = "Most of the times, rather than the situation itself, we find ourselves attached to the pain and negativity it causes. it's hard to accept something real and out of control is causing this pain. Think of the problem you wrote about. Are these similar to the reactions you have in response to that?";

  final List<String> buttonList = [
    "I can’t deal with this.",
    "This is not fair.",
    "Things shouldn’t be like this.",
    "I can’t believe this is happening.",
    "It’s not right.",
    "Things should be different.",
    "Why is this happening to me?",
    "Blaming yourself",
    "Feeling stuck",
    "Thinking you can't change anything",
    "Wishing things were different",
    "Being angry with the world",
    "Resorting to bad habits",
    "Disappointed in self or others",
    "Feeling resentful",
    "Holding grudges.",
  ];

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService.logScreenEntry(
          userId!, "track-2", "module-5", "screen-5(CaseA-S2)").then((ref) {
        activityDocRef = ref;
      });
    }
  }

  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef:activityDocRef!,
      );
    }
    super.onClose();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //         userId!, "track-2", "module-5", "screen-5(CaseA-S2)");
  //   }
  // }
}
