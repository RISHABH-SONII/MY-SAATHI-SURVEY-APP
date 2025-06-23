import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s13/t3m4s13_controller.dart';

class T3m4s13Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m4s13Controller());
  }
}