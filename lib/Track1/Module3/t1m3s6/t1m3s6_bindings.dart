import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s6/t1m3s6_controller.dart';
class T1m3s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m3s6Controller());
  }
}