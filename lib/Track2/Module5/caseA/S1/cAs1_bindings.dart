import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S1/cAs1_controller.dart';

class CaS1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CaS1Controller());
  }
}