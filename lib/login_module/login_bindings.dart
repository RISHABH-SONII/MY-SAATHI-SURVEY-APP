import 'package:get/get.dart';
import 'package:research_app/login_module/login_controller.dart';

class LoginBindings implements Bindings{
  @override
  void dependencies(){
    Get.put(LoginController());
  }
}