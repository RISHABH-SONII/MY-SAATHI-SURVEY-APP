import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s5/t3m2s5_controller.dart';

class T3m2s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m2s5Controller());
  }
}