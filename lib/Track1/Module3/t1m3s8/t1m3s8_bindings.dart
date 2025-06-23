import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s8/t1m3s8_controller.dart';
class T1m3s8Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m3s8Controller());
  }
}