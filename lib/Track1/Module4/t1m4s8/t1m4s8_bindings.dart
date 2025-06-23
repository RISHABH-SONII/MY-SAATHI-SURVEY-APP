import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s8/t1m4s8_controller.dart';

class T1m4s8Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s8Controller());
  }
}