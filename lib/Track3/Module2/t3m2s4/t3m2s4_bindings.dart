import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s4/t3m2s4_controller.dart';

class T3m2s4Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m2s4Controller());
  }
}