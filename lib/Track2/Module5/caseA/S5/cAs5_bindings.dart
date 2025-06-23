import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S5/cAs5_controller.dart';

class CaS5Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CaS5Controller());
  }
}