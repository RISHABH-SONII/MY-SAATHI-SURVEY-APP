import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module1/t3m1s5/t3m1s5_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class T3m1s5 extends StatelessWidget {
  T3m1s5({super.key});

  final T3m1s5Controller controller = Get.put(T3m1s5Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Emotions",
        isArrowBack: true,
        actionIconName: Icons.home,
        actionOnTap: () {
          Get.offAllNamed(Routes.dashBoardScreen);
        },
        actionIconName2: Icons.help,
        actionOnTap2: () {
          MyFunctions.openWhatsApp(
            phoneNumber: "919674308981",
            // Use country code + number (no '+' sign)
            message:
                "Hi, I'm facing an issue with the app. Could you please help me resolve it?",
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              controller.youtubeController.pause(); // Stop the video
              // 👇 Save playback time manually
              controller.savePlaybackTime();
              Get.toNamed(Routes.t3M1S6);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                  content:
                      "In general, the idea is that emotions and feelings are in \"your mind\", and you are supposed to control your thoughts. It is only partially true- we keep on missing the crucial link that is our body.\n\nHave you ever noticed that when you’re anxious, your heart races or your shoulders tense up? Or when you’re sad, you might feel that heaviness in your chest? That’s your body sending signals about your emotional state. Sometimes, we are too busy or distracted to notice them, but our bodies are constantly “speaking” to us. Ancient practices like yoga and meditation help in recognizing these emotional cues that your body is showing you.\n\nFollow along this video to start practicing this:"),
              5.kh,
              SizedBox(
                child: Column(
                  children: [
                    AspectRatio(
                      aspectRatio: 16 / 9,
                      child: YoutubePlayer(
                        controller: controller.youtubeController,
                        showVideoProgressIndicator: true,
                        bottomActions: const [
                          CurrentPosition(),
                          ProgressBar(isExpanded: true),
                          RemainingDuration(),
                          PlaybackSpeedButton(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
