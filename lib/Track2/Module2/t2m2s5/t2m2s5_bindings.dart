import 'package:get/get.dart';
import 'package:research_app/Track2/Module2/t2m2s5/t2m2s5_controller.dart';

class T2m2s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m2s5Controller());
  }
}