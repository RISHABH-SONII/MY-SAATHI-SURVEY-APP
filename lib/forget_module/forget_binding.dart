import 'package:get/get.dart';
import 'package:research_app/forget_module/forget_controller.dart';

class ForgetBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => ForgetController());
  }
}