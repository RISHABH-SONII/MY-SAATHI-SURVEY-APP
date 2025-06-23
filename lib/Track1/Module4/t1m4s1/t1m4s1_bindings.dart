import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s1/t1m4s1_controller.dart';

class T1m4s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s1Controller);
  }
}