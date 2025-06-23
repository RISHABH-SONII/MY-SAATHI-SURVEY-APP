import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s1/t1m3s1_controller.dart';

class T1m3s1Bindings extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m3s1Controller());
  }
}