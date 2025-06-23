import 'package:get/get.dart';
import 'package:research_app/Track3/Module5/t3m5s9/t3m5s9_controller.dart';

class T3m5s9Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m5s9Controller());
  }
}