import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s5/t3m4s5_controller.dart';

class T3m4s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m4s5Controller());
  }
}