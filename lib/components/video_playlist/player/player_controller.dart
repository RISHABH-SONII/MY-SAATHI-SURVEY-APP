import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:flutter/services.dart';

class PlayerController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  late YoutubePlayerController youtubeController;
  Duration currentPlaybackTime = Duration.zero;
  RxString playListName = "".obs;
  RxString videoTitle = ''.obs;
  RxString videoId = ''.obs;

  @override
  void onInit() {
    super.onInit();
    videoTitle.value = Get.arguments["title"];
    videoId.value = Get.arguments["id"];
    playListName.value = Get.arguments["playListName"];
    initializeYoutubePlayer();
  }

  void _videoListener() {
    if (youtubeController.value.isPlaying) {
      currentPlaybackTime = youtubeController.value.position;
      // You can add a print here to debug
      print("Current playback: ${currentPlaybackTime.inSeconds} seconds");
    }
  }

  void initializeYoutubePlayer() {
    youtubeController = YoutubePlayerController(
      initialVideoId: videoId.value,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        enableCaption: true,
        controlsVisibleAtStart: true,
        forceHD: true,
      ),
    )..addListener(() {
      final isFullScreen = youtubeController.value.isFullScreen;
      SystemChrome.setPreferredOrientations(
        isFullScreen
            ? [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]
            : [DeviceOrientation.portraitUp],
      );
      if (youtubeController.value.isPlaying) {
        currentPlaybackTime = youtubeController.value.position;
        // You can add a print here to debug
        print("Current playback: ${currentPlaybackTime.inSeconds} seconds");
      }
    });
  }

  void savePlaybackTime() {
    if (userId == null) return;
    saveVideoPlaybackTime(
        videoTitle: _sanitizeCollectionName(videoTitle.value),
        videoId: videoId.value,
        playedSeconds: currentPlaybackTime.inSeconds,
        screenName: playListName.value,
    );
  }

  String _sanitizeCollectionName(String title) {
    // Convert to lowercase, replace spaces with underscores, remove special chars
    return title
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9]'), '_')
        .replaceAll(RegExp(r'_+'), '_');
  }

  @override
  void onClose() {
    youtubeController.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    super.onClose();
  }

}
