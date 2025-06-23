import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s4/t1m1s4_controller.dart';

class T1m1s4Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m1s4Controller());
  }
}