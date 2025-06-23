import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s10/t1m4s10_controller.dart';

class T1m4s10Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s10Controller());
  }
}