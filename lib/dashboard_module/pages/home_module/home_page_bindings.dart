import 'package:get/get.dart';
import 'package:research_app/dashboard_module/pages/home_module/home_page_controller.dart';

class HomePageBindings implements Bindings{
  @override
  void dependencies() {
   Get.lazyPut(() => HomePageController());
  }
}