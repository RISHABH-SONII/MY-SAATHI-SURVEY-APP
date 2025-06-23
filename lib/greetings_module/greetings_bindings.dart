import 'package:get/get.dart';
import 'package:research_app/greetings_module/greetings_controller.dart';

class GreetingsScreenBindings implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => GreetingsScreenController());
  }
}