import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s3/t1m4s3_controller.dart';

class T1m4s3Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m4s3Controller());
  }
}