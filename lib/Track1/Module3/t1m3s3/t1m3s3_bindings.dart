import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s3/t1m3s3_controller.dart';

class T1m3s3Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T1m3s3Controller());
  }
}