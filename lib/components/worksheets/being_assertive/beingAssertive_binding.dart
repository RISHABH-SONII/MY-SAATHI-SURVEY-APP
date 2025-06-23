import 'package:get/get.dart';
import 'package:research_app/components/worksheets/being_assertive/beingAssertive_controller.dart';

class BeingAssertiveBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => BeingAssertiveController());
  }
}