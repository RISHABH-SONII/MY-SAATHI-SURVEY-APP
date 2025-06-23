import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s6/t1m5s6_controller.dart';

class T1m5s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m5s6Controller());
  }
}