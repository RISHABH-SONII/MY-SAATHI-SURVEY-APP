import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/SUD_Scale/sudScale_service.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/utils/user_preferences.dart';

class T3m1s10Controller extends GetxController {
  final SudScaleService service = Get.find<SudScaleService>();
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;
  late double previousScaleValue;
  double currentScaleValue = 0.0;
  bool isLower = false;
  bool isHigher = false;
  bool isSame = true;
  RxBool scaleChanged = false.obs;

  @override
  void onInit() {
    super.onInit();
    screenLaunch();
  }

  void screenLaunch() async{
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-1", "screen-10")
          .then((ref) {
        activityDocRef = ref;
      });
      previousScaleValue = await UserPref().getSliderValue();
      currentScaleValue = service.sliderValue.value;

      ever<double>(service.sliderValue, (val) {
        scaleChanged.value = true;
        currentScaleValue = val;
          isLower = false;
          isHigher = false;
          isSame = false;

          if (currentScaleValue < previousScaleValue) {
            isLower = true;
          } else if (currentScaleValue > previousScaleValue) {
            isHigher = true;
          } else {
            isSame = true;
          }
          update(); // Now safely triggers GetBuilder
      });
    }
  }
  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef: activityDocRef!,
      );
      service.sliderValue.value = previousScaleValue;
    }
    super.onClose();
  }

// @override
// void dispose() {
//   super.dispose();
//   if (userId != null) {
//     screenTimeService.logScreenExit(
//         userId!, "track-3", "module-1", "screen-10");
//   }
// }
}
