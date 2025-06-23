import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/components/SUD_Scale/sudScale_service.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m1s4Controller extends GetxController {
  final SudScaleService service = Get.find<SudScaleService>();
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-1", "screen-4")
          .then((ref) {
        activityDocRef = ref;
      });
      service.sliderValue.value = 0.0;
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
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //         userId!, "track-3", "module-1", "screen-4");
  //   }
  // }
}
