import 'package:get/get.dart';
import 'package:research_app/Track2/Module4/t2m4s3/t2m4s3_controller.dart';

class T2m4s3Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T2m4s3Controller());
  }
}