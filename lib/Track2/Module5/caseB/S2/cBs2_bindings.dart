import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseB/S2/cBs2_controller.dart';

class CbS2Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CbS2Controller());
  }
}