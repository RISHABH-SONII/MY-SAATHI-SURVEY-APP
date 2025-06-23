import 'package:get/get.dart';
import 'package:research_app/components/worksheets/building_social_support/buildingSocialSupport_controller.dart';

class BuildingSocialSupportBinding implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => BuildingSocialSupportController());
  }
}