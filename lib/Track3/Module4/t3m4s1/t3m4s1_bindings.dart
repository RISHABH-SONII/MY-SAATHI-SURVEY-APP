import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s1/t3m4s1_controller.dart';

class T3m4s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m4s1Controller());
  }
}