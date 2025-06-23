import 'package:get/get.dart';
import 'package:research_app/track_percent_indicator/track_percent_indicator_controller.dart';

class TrackPercentIndicatorBindings implements Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(()=>TrackPercentIndicatorController());
  }

}