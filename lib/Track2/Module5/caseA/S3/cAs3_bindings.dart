import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S3/cAs3_controller.dart';

class CaS3Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CaS3Controller());
  }
}