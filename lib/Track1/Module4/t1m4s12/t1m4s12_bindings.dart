import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s12/t1m4s12_controller.dart';

class T1m4s12Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s12Controller());
  }
}