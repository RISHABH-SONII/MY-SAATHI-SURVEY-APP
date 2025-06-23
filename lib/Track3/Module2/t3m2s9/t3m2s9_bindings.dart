import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s9/t3m2s9_controller.dart';

class T3m2s9Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m2s9Controller());
  }
}