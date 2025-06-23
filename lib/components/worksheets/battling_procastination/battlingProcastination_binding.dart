import 'package:get/get.dart';
import 'package:research_app/components/worksheets/battling_procastination/battlingProcastination_controller.dart';

class BattlingProcastinationBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => BattlingProcastinationController());
  }
}