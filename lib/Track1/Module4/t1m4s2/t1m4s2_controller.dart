import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m4s2Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  final List<String> faqList = [
    "Why do I avoid situations that make me anxious?",
    "How does avoidance make my anxiety worse?",
    "Can avoidance ever be a good thing?",
  ];

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-1", "module-4", "screen-2")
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
//     screenTimeService.logScreenExit(userId!, "track-1", "module-4", "screen-2");
//   }
// }
}
