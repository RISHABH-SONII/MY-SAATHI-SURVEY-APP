import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class T3m5s4Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  late YoutubePlayerController youtubeController;
  Duration currentPlaybackTime = Duration.zero;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-5", "screen-4")
          .then((ref) {
        activityDocRef = ref;
      });
    }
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
      initialVideoId: "1yQX1y7zMAg", // Default video ID
      flags: const YoutubePlayerFlags(autoPlay: false),
    )..addListener(_videoListener);
  }

  void savePlaybackTime() {
    if (userId == null) return;
    saveVideoPlaybackTime(
        videoTitle: 'leaves_on_a_stream_meditation',
        videoId: '1yQX1y7zMAg',
        playedSeconds: currentPlaybackTime.inSeconds,
        screenName: "Track 3 Module 5 Screen 4"
    );
  }
  
  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef:activityDocRef!,
      );
    }
    youtubeController.dispose();
    super.onClose();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //         userId!, "track-3", "module-5", "screen-4");
  //   }
  //   youtubeController.dispose();
  // }
}
