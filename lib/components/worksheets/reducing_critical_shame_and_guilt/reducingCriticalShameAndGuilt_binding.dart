import 'package:get/get.dart';
import 'package:research_app/components/worksheets/reducing_critical_shame_and_guilt/reducingCriticalShameAndGuilt_controller.dart';

class ReducingCriticalShameAndGuiltBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ReducingCriticalShameAndGuiltController());
  }
}