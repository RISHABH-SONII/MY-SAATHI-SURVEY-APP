import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/t2m5s1/t2m5s1_controller.dart';

class T2m5s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m5s1Controller());
  }
}