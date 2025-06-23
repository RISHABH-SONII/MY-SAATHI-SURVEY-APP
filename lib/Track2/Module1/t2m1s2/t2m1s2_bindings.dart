import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s2/t2m1s2_controller.dart';
class T2m1s2Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m1s2Controller());
  }
}