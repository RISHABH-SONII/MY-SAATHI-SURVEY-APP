import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseB/S3/cBs3_controller.dart';

class CbS3Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => CbS3Controller());
  }
}