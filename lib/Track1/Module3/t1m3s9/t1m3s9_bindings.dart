import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s9/t1m3s9_controller.dart';
class T1m3s9Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m3s9Controller());
  }
}