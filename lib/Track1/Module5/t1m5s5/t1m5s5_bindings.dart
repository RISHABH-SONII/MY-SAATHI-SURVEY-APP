import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s5/t1m5s5_controller.dart';

class T1m5s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m5s5Controller());
  }
}