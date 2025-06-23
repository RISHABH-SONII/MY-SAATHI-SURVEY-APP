import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/t2m5s5/t2m5s5_controller.dart';

class T2m5s5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m5s5Controller());
  }
}