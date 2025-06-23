import 'package:get/get.dart';
import 'package:research_app/Track1/Module2/t1m2s5/t1m2s5_controller.dart';

class T1m2s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m2s5Controller());
  }
}