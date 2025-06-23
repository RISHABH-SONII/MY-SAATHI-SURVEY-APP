import 'package:get/get.dart';
import 'package:research_app/Track3/Module3/t3m3s10/t3m3s10_controller.dart';

class T3m3s10Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m3s10Controller());
  }
}