import 'package:get/get.dart';
import 'package:research_app/Track2/Module4/t2m4s1/t2m4s1_controller.dart';

class T2m4s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m4s1Controller());
  }
}