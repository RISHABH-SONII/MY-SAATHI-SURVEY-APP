import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s13/t1m3s13_controller.dart';
class T1m3s13Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m3s13Controller());
  }
}