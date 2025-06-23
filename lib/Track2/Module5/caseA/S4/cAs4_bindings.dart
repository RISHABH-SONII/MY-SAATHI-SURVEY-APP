import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S4/cAs4_controller.dart';

class CaS4Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CaS4Controller());
  }
}