import 'package:get/get.dart';
import 'package:research_app/Track2/track2Details/track2Details_controller.dart';

class Track2DetailBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => Track2DetailController());
  }
}