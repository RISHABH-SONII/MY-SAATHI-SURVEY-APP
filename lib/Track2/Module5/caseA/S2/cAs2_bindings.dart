import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S2/cAs2_controller.dart';

class CaS2Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CaS2Controller());
  }
}