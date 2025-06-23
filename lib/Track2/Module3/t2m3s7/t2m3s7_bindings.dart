import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s7/t2m3s7_controller.dart';

class T2m3s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m3s7Controller());
  }
}