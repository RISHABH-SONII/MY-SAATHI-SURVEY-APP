import 'package:get/get.dart';
import 'package:research_app/Track3/Module1/t3m1s4/t3m1s4_controller.dart';

class T3m1s4Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m1s4Controller());
  }
}