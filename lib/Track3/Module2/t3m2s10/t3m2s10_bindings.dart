import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s10/t3m2s10_controller.dart';

class T3m2s10Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m2s10Controller());
  }
}