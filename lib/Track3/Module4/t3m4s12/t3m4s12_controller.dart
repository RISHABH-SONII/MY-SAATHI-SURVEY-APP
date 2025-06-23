import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/SUD_Scale/sudScale_service.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/utils/user_preferences.dart';

class T3m4s12Controller extends GetxController {
  final SudScaleService service = Get.find<SudScaleService>();
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  TextEditingController s12TextController = TextEditingController();
  late DocumentReference? activityDocRef;
  late double previousScaleValue;
  double currentScaleValue = 0.0;
  bool isLower = false;
  bool isHigher = false;
  bool isSame = true;
  RxBool scaleChanged = false.obs;

  final List<String> headers = [
    "1. If the latter SUDS score is higher",
    "2. If the latter SUDS score is the same",
    "3. If the latter SUDS score is lower",
  ];

  final List<String> contents = [
    "“Your distress level rose a bit—this can happen when you first try new techniques or think deeply about your issues. The important part is that you’re checking in with yourself and practicing. Let’s keep building on this awareness and continue exploring ways to help you feel more at ease.”",
    "“Your distress level didn’t change this time, and that’s perfectly okay. Sometimes it takes a few practices before you notice a difference. Every check-in is a step forward in understanding what works for you—keep at it!”",
    "“Your distress level went down—well done! Even a slight decrease can mean you’re learning to handle things  more calmly. Celebrate this progress, and remember that each time you practice, you’re strengthening your ability to manage your problems.”",
  ];

  @override
  void onInit() {
    super.onInit();
    screenLaunch();
  }

  void screenLaunch() async{
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-4", "screen-12")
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
//         userId!, "track-3", "module-4", "screen-12");
//   }
// }
}
