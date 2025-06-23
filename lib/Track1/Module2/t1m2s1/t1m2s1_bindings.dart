import 'package:get/get.dart';
import 'package:research_app/Track1/Module2/t1m2s1/t1m2s1_controller.dart';

class T1m2s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m2s1Controller());
  }
}