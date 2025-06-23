import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s3/middleState/middleState_controller.dart';

class MiddleStateBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => MiddleStateController());
  }
}