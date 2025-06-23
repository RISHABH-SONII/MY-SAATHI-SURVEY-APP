import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m1s3Controller extends GetxController{
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;
  final List<String> faqList = [
    'How do thought traps really work?',
    'But what if what I\'m thinking is actually really appropriate to the situation?',
    'What do these look like in real life?',
  ];
  @override
  void onInit() {
    super.onInit();
    if(userId != null){
      screenTimeService.logScreenEntry(userId!, "track-1", "module-1", "screen-3").then((ref) {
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
  //     screenTimeService.logScreenExit(userId!, "track-1", "module-1", "screen-3");
  //   }
  // }
}