import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s12/t1m3s12_controller.dart';
class T1m3s12Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m3s12Controller());
  }
}