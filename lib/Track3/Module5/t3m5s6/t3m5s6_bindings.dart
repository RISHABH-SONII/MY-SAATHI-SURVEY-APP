import 'package:get/get.dart';
import 'package:research_app/Track3/Module5/t3m5s6/t3m5s6_controller.dart';

class T3m5s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m5s6Controller());
  }
}