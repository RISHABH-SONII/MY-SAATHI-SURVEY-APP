import 'package:get/get.dart';
import 'package:research_app/components/admin_Suds/admin_suds_controller.dart';

class AdminSudsBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => AdminSudsController());
  }
}