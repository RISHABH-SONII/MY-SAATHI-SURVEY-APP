import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s2/t1m1s2_controller.dart';

class T1m1s2Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m1s2Controller());
  }
}