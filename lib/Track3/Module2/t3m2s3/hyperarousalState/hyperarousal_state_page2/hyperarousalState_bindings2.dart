import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s3/hyperarousalState/hyperarousal_state_page2/hyperarousalState_controller2.dart';

class HyperArousalStateBindings2 implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => HyperArousalStateController2());
  }
}