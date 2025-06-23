import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s11/t1m1s11_controller.dart';

class T1m1s11Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m1s11Controller());
  }
}