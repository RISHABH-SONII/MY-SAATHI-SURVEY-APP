import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s5/t2m1s5_controller.dart';

class T2m1s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m1s5Controller());
  }
}