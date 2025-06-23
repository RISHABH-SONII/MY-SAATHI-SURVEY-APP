import 'package:get/get.dart';
import 'package:research_app/Track1/trackDetails/trackDetail_controller.dart';

class TrackDetailBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => TrackDetailController());
  }
}