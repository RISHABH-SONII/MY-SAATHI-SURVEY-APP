import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s13/t1m5s13_controller.dart';

class T1m5s13Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m5s13Controller());
  }
}