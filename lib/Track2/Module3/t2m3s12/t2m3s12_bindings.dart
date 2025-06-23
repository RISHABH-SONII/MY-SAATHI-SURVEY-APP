import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s12/t2m3s12_controller.dart';

class T2m3s12Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m3s12Controller());
  }
}