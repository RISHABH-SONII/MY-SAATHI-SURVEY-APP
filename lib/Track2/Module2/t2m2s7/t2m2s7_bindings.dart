import 'package:get/get.dart';
import 'package:research_app/Track2/Module2/t2m2s7/t2m2s7_controller.dart';

class T2m2s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m2s7Controller());
  }
}