import 'package:get/get.dart';
import 'package:research_app/Track1/Module2/t1m2s6/t1m2s6_controller.dart';

class T1m2s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m2s6Controller());
  }
}