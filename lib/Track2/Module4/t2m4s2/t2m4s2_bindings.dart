import 'package:get/get.dart';
import 'package:research_app/Track2/Module4/t2m4s2/t2m4s2_controller.dart';

class T2m4s2Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m4s2Controller());
  }
}