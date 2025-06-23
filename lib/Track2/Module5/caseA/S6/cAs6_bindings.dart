import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S6/cAs6_controller.dart';

class CaS6Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CaS6Controller());
  }
}