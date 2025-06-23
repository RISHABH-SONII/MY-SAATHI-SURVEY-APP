import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get/get.dart';

class HomePageController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    subscribeToTopic();
  }

  void subscribeToTopic() async{
    await FirebaseMessaging.instance.subscribeToTopic("all_users");
  }
}