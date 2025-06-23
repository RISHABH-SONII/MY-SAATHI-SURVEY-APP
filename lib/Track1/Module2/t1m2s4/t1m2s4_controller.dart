import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class T1m2s4Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late YoutubePlayerController youtubeController;
  Duration currentPlaybackTime = Duration.zero;
  late DocumentReference? activityDocRef;


  @override
  void onInit() {
    super.onInit();
    if(userId != null){
      screenTimeService.logScreenEntry(userId!, "track-1", "module-2", "screen-4").then((ref) {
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
      initialVideoId: "SNqYG95j_UQ", // Default video ID
      flags: const YoutubePlayerFlags(autoPlay: false),
    )..addListener(_videoListener);
  }

  void savePlaybackTime() {
    if (userId == null) return;
    saveVideoPlaybackTime(
        videoTitle: 'progressive_muscle_relaxation_an_essential_anxiety_skill',
        videoId: 'SNqYG95j_UQ',
        playedSeconds: currentPlaybackTime.inSeconds,
        screenName: "Track-1 Module-2 Screen-4"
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
  //   if(userId != null){
  //     screenTimeService.logScreenExit(userId!, "track-1", "module-2", "screen-4");
  //   }
  //   youtubeController.dispose();
  // }
}
