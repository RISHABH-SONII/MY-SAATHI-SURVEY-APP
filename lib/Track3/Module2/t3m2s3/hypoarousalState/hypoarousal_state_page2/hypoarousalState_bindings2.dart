import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s3/hypoarousalState/hypoarousal_state_page2/hypoarousalState_controller2.dart';

class HypoArousalStateBindings2 implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => HypoArousalStateController2());
  }

}