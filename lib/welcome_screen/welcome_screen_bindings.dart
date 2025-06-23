import 'package:get/get.dart';
import 'package:research_app/welcome_screen/welcome_screen_controller.dart';

class WelcomeScreenBindings implements Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>WelcomeScreenController());
  }
}