import 'package:get/get.dart';
import 'package:research_app/Track3/Module3/t3m3s7/t3m3s7_controller.dart';

class T3m3s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m3s7Controller());
  }
}