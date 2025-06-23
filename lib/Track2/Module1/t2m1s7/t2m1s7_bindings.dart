import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s7/t2m1s7_controller.dart';

class T2m1s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m1s7Controller());
  }
}