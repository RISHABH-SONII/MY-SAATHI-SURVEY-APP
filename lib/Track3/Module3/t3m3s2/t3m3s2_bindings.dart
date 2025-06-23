import 'package:get/get.dart';
import 'package:research_app/Track3/Module3/t3m3s1/t3m3s1_controller.dart';
import 'package:research_app/Track3/Module3/t3m3s2/t3m3s2_controller.dart';

class T3m3s2Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m3s2Controller());
  }
}