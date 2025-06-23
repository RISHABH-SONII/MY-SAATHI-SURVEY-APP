import 'package:get/get.dart';
import 'package:research_app/components/worksheets/anger_management/anger_management_controller.dart';

class AngerManagementBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => AngerManagementController);
  }
}