import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m5s3Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  final List<String> faqList = [
    "Does self-compassion mean lowering my standards or giving up on self-improvement?",
    "What if I’m worried that being self-compassionate will make me too self-focused?",
    "What about guilt or shame—can self-compassion help with those?",
    "What Are the “Inner Critic” and the “Experiencing Self”?",
  ];

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-1", "module-5", "screen-3")
          .then((ref) {
        activityDocRef = ref;
      });
    }
  }

  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef: activityDocRef!,
      );
    }
    super.onClose();
  }
// @override
// void dispose() {
//   super.dispose();
//   if(userId != null){
//     screenTimeService.logScreenExit(userId!, "track-1", "module-5", "screen-3");
//   }
// }
}
