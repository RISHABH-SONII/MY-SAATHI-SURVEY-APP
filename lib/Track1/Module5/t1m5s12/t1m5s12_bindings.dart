import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s12/t1m5s12_controller.dart';

class T1m5s12Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m5s12Controller());
  }
}