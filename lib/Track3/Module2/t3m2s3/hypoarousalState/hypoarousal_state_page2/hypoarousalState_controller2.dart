import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class HypoArousalStateController2 extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  Rx<double> sliderValue = 0.0.obs;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(
              userId!, "track-3", "module-2", "screen-3(hypoarousalState-2)")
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
}
