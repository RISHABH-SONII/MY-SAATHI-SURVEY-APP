import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m2s2Controller extends GetxController{
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  final List<String> faqList = [
    'What if I feel uncomfortable or more anxious while doing relaxation?',
    'Are there any important cautions or risks I should be aware of before trying Muscle relaxation?',
    'How often should I practice Muscle Relaxation, and when can I expect to feel results?',
  ];
  @override
  void onInit() {
    super.onInit();
    if(userId != null){
      screenTimeService.logScreenEntry(userId!, "track-1", "module-2", "screen-2").then((ref) {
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
  //   if(userId != null){
  //     screenTimeService.logScreenExit(userId!, "track-1", "module-2", "screen-2");
  //   }
  // }
}