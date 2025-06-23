import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s6/t2m1s6_controller.dart';

class T2m1s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m1s6Controller());
  }
}