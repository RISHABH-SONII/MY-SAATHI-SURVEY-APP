import 'package:get/get.dart';
import 'package:research_app/sign_up_module/sign_up_controller.dart';

class SignUpBindings implements Bindings{
  @override
  void dependencies() {
   Get.put(SignUpController());
  }
}