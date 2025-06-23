import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s7/t3m4s7_controller.dart';

class T3m4s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m4s7Controller());
  }
}