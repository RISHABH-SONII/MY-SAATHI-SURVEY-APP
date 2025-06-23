import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s7/t1m3s7_controller.dart';
class T1m3s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m3s7Controller());
  }
}