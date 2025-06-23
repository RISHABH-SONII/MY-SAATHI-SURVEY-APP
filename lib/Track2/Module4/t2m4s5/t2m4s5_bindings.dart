import 'package:get/get.dart';
import 'package:research_app/Track2/Module4/t2m4s5/t2m4s5_controller.dart';

class T2m4s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m4s5Controller());
  }
}