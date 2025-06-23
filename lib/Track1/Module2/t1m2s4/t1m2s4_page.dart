import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module2/t1m2s4/t1m2s4_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class T1m2s4 extends StatelessWidget {
  T1m2s4({super.key});

  final T1m2s4Controller controller = Get.put(T1m2s4Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Muscle Relaxation",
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
              // controller.screenTimeService.logScreenExit(controller.userId!, "track-1", "module-2", "screen-4");
              controller.youtubeController.pause();
              // 👇 Save playback time manually
              controller.savePlaybackTime();
              Get.toNamed(Routes.t1M2S5);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: AspectRatio(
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
      ),
    );
  }
}
