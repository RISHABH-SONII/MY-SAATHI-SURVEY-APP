import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s7/t1m4s7_controller.dart';

class T1m4s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s7Controller());
  }
}