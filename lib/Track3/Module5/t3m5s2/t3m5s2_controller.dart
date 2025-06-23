import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m5s2Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  final List<String> faqList = [
    "What’s the difference between acceptance and simply giving up or resigning myself?",
    "If I accept my emotions, doesn’t that mean I’m stuck with them forever?",
    "How do I accept an emotion that feels morally “wrong,” like rage, jealousy, or shame?",
    "Can acceptance become a form of avoidance if I’m always just ‘accepting’ and not changing anything?",
  ];

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-5", "screen-2")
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
      );
    }
    super.onClose();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //         userId!, "track-3", "module-5", "screen-2");
  //   }
  // }
}
