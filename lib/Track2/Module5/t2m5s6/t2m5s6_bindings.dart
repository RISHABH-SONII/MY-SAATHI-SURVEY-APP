import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/t2m5s6/t2m5s6_controller.dart';

class T2m5s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m5s6Controller());
  }
}