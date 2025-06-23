import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s11/t2m1s11_controller.dart';

class T2m1s11Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m1s11Controller());
  }
}