import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s3/hypoarousalState/hypoarousal_state_page1/hypoarousalState_controller.dart';


class HypoArousalStateBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => HypoArousalStateController());
  }

}