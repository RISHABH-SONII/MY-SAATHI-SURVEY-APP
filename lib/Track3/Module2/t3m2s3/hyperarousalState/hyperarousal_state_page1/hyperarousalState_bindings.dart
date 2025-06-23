import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s3/hyperarousalState/hyperarousal_state_page1/hyperarousalState_controller.dart';


class HyperArousalStateBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => HyperArousalStateController());
  }

}