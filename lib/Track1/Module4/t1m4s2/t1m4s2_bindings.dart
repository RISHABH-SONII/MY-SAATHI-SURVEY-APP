import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s2/t1m4s2_controller.dart';

class T1m4s2Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s2Controller());
  }
}