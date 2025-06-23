import 'package:get/get.dart';
import 'package:research_app/components/worksheets/addressing_avoidance/addressingAvoidance_controller.dart';

class AddressingAvoidanceBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => AddressingAvoidanceController());
  }
}