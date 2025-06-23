import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s1/t1m5s1_controller.dart';

class T1m5s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m5s1Controller());
  }
}