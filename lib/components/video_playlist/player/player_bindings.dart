import 'package:get/get.dart';
import 'package:research_app/components/video_playlist/player/player_controller.dart';

class PlayerBindings implements Bindings{
  @override
  void dependencies() {
    Get.lazyPut(()=>PlayerController());
  }
}