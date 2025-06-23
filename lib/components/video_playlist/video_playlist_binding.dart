import 'package:get/get.dart';
import 'package:research_app/components/video_playlist/video_playlist_controller.dart';

class VideoPlaylistBinding implements Bindings{
  @override
  void dependencies() {
    // TODO: implement dependencies
    Get.lazyPut(() => VideoPlaylistController());
  }
}