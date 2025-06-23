import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s1/t3m2s1_controller.dart';

class T3m2s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m2s1Controller());
  }
}