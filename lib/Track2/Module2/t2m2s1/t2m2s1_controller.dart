import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/utils/user_preferences.dart';

class T2m2s1Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  var userName = "".obs;
  final List<String> faqList = [
    "How do I keep up with activity monitoring when life is hectic?",
    "I’m noticing repetitive activities that I thought were “relaxing,” but they correlate with low mood. What should I do?",
  ];

  @override
  void onInit() async {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-2", "module-2", "screen-1")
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
  //         userId!, "track-2", "module-2", "screen-1");
  //   }
  // }
}
