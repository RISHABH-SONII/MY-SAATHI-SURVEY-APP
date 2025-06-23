import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s7/t3m2s7_controller.dart';

class T3m2s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m2s7Controller());
  }
}