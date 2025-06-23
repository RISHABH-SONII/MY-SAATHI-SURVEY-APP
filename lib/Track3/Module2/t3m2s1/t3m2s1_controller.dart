import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/utils/user_preferences.dart';

class T3m2s1Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  var userName = "".obs;

  @override
  void onInit() async {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-2", "screen-1")
          .then((ref) {
        activityDocRef = ref;
      });
    }
    userName.value = (await UserPref().getNickName())!;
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
  //         userId!, "track-3", "module-2", "screen-1");
  //   }
  // }
}
