import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s12/t3m4s12_controller.dart';

class T3m4s12Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m4s12Controller());
  }
}