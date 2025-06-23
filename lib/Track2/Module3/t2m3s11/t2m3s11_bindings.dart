import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s11/t2m3s11_controller.dart';

class T2m3s11Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m3s11Controller());
  }
}