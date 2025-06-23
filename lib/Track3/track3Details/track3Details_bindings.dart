import 'package:get/get.dart';
import 'package:research_app/Track3/track3Details/track3Details_controller.dart';

class Track3DetailBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => Track3DetailController());
  }
}