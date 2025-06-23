import 'package:get/get.dart';
import 'package:research_app/Track3/Module3/t3m3s6/t3m3s6_controller.dart';

class T3m3s6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m3s6Controller());
  }
}