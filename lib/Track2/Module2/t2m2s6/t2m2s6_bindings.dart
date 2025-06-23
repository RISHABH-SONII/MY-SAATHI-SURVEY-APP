import 'package:get/get.dart';
import 'package:research_app/Track2/Module2/t2m2s6/t2m2s6_controller.dart';

class T2m2s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m2s6Controller());
  }
}