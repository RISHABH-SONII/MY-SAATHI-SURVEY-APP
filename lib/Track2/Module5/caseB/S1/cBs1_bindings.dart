import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseB/S1/cBs1_controller.dart';

class CbS1Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CbS1Controller());
  }
}