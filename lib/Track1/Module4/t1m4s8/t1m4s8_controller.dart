import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m4s8Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  RxInt countdown = 45.obs; // Countdown timer in seconds
  RxBool isButtonEnabled = false.obs; // Controls button state
  Timer? _timer; // Timer instance

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-1", "module-4", "screen-8")
          .then((ref) {
        activityDocRef = ref;
      });
    }
    startCountdown();
  }
  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef:activityDocRef!,
      );
    }
    _timer?.cancel();
    super.onClose();
  }
  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //         userId!, "track-1", "module-4", "screen-8");
  //   }
  //   _timer?.cancel();
  // }

  void startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (countdown.value > 0) {
        countdown.value--; // Decrease countdown
      } else {
        isButtonEnabled.value = true; // Enable button
        timer.cancel(); // Stop timer
      }
    });
  }
}
