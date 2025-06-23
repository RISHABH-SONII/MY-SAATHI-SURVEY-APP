import 'package:get/get.dart';
import 'package:research_app/Track3/Module1/t3m1s7/t3m1s7_controller.dart';

class T3m1s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m1s7Controller());
  }
}