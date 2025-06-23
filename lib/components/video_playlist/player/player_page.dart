import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/video_playlist/player/player_controller.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:flutter/services.dart';

class Player extends StatelessWidget {
  Player({super.key});

  final PlayerController controller = Get.put(PlayerController());

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerBuilder(
      player: YoutubePlayer(
        controller: controller.youtubeController,
        showVideoProgressIndicator: true,
        bottomActions: const [
          CurrentPosition(),
          ProgressBar(isExpanded: true),
          RemainingDuration(),
          PlaybackSpeedButton(),
          FullScreenButton(),
        ],
      ),
      builder: (context, player) {
        return Scaffold(
          appBar: CustomAppBar2(
            titleText: controller.playListName.value,
            isArrowBack: true,
            onTap: () {
              controller.savePlaybackTime();
              Get.back();
              SystemChrome.setPreferredOrientations([
                DeviceOrientation.portraitUp,
              ]);
            },
          ),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: player,
              ),
              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: boxShadowColor,
                ),
                padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 10),
                child: Obx(() => ContentProvider(
                  color: contentTextColor,
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0,
                  content: controller.videoTitle.value,
                )),
              ),
            ],
          ),
        );
      },
    );
  }
}
