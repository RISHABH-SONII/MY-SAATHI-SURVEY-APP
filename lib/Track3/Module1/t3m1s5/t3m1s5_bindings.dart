import 'package:get/get.dart';
import 'package:research_app/Track3/Module1/t3m1s5/t3m1s5_controller.dart';

class T3m1s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m1s5Controller());
  }
}