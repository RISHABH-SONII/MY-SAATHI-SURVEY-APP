import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s10/t1m1s10_controller.dart';

class T1m1s10Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m1s10Controller());
  }
}