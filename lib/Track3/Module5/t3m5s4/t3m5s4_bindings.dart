import 'package:get/get.dart';
import 'package:research_app/Track3/Module5/t3m5s4/t3m5s4_controller.dart';

class T3m5s4Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m5s4Controller());
  }
}