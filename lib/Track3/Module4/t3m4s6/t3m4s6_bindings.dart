import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s6/t3m4s6_controller.dart';

class T3m4s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m4s6Controller());
  }
}