import 'package:get/get.dart';
import 'package:research_app/Track3/Module5/t3m5s7/t3m5s7_controller.dart';

class T3m5s7Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m5s7Controller());
  }
}