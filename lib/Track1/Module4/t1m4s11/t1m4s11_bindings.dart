import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s11/t1m4s11_controller.dart';

class T1m4s11Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s11Controller());
  }
}