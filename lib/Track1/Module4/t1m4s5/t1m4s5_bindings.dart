import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s5/t1m4s5_controller.dart';

class T1m4s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s5Controller());
  }
}