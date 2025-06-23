import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s8/t2m3s8_controller.dart';

class T2m3s8Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m3s8Controller());
  }
}