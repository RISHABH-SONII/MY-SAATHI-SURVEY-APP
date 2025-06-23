import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s9/t2m1s9_controller.dart';

class T2m1s9Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m1s9Controller());
  }
}