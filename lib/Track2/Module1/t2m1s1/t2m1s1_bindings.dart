import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s1/t2m1s1_controller.dart';

class T2m1s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m1s1Controller());
  }
}