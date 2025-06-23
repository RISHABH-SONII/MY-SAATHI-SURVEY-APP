import 'package:get/get.dart';
import 'package:research_app/Track2/Module4/t2m4s7/t2m4s7_controller.dart';

class T2m4s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m4s7Controller());
  }
}