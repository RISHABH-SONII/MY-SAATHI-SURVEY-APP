import 'package:get/get.dart';
import 'package:research_app/Track2/Module2/t2m2s1/t2m2s1_controller.dart';

class T2m2s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m2s1Controller());
  }
}