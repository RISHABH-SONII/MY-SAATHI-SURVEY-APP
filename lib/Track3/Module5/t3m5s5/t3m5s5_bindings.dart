import 'package:get/get.dart';
import 'package:research_app/Track3/Module5/t3m5s5/t3m5s5_controller.dart';

class T3m5s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m5s5Controller());
  }
}