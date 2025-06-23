import 'package:get/get.dart';
import 'package:research_app/Track3/Module1/t3m1s2/t3m1s2_controller.dart';
import 'package:research_app/Track3/Module1/t3m1s3/t3m1s3_controller.dart';

class T3m1s3Bindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => T3m1s3Controller());
  }
}