import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s1/t2m3s1_controller.dart';

class T2m3s1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m3s1Controller());
  }
}