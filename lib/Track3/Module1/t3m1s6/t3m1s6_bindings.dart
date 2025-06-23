import 'package:get/get.dart';
import 'package:research_app/Track3/Module1/t3m1s6/t3m1s6_controller.dart';

class T3m1s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m1s6Controller());
  }
}