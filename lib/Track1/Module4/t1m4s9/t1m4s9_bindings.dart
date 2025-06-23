import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s9/t1m4s9_controller.dart';

class T1m4s9Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s9Controller());
  }
}