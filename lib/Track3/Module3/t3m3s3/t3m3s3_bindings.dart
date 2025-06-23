import 'package:get/get.dart';
import 'package:research_app/Track3/Module3/t3m3s3/t3m3s3_controller.dart';

class T3m3s3Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m3s3Controller());
  }
}