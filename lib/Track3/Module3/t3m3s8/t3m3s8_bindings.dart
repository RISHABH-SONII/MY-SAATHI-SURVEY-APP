import 'package:get/get.dart';
import 'package:research_app/Track3/Module3/t3m3s8/t3m3s8_controller.dart';

class T3m3s8Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m3s8Controller());
  }
}