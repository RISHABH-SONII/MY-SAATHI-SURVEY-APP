import 'package:get/get.dart';
import 'package:research_app/Track3/Module5/t3m5s10/t3m5s10_controller.dart';

class T3m5s10Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m5s10Controller());
  }
}