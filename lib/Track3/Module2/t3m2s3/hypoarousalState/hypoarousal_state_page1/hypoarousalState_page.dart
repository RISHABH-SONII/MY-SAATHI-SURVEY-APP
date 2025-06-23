import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s3/hypoarousalState/hypoarousal_state_page1/hypoarousalState_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class HypoArousalStatePage extends StatelessWidget {
  HypoArousalStatePage({super.key});

  final HypoArousalStateController controller =
      Get.put(HypoArousalStateController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Activating Your Body & Senses",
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
              controller.youtubeController.pause();
              // 👇 Save playback time manually
              controller.savePlaybackTime();
              Get.toNamed(Routes.hypoarousalState2, arguments: "");
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ContentProvider(
              content:
                  "You might be in a hypoaroused state, where energy is low and you might feel detached or unmotivated. It is important to feel connected to your environment and body at this moment. To do that, You can follow along this:",
            ),
            10.kh,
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
            10.kh,
            const Center(
              child: ContentProvider(
                content: "or choose any of these !",
              ),
            ),
            10.kh,
            const ContentProvider(
              isRichText: true,
              richTextSegments: [
                {"Play an Upbeat Song: ": true},
                {"Move to the music for a minute. ": false},
              ],
            ),
            10.kh,
            const ContentProvider(
              isRichText: true,
              richTextSegments: [
                {"Take a few stretches: ": true},
                {
                  "Stand, roll your shoulders, loosen tension. If you want you can exercise a bit too. ":
                      false
                },
              ],
            ),
            const ContentProvider(
              isRichText: true,
              richTextSegments: [
                {"Focus on an object: ": true},
                {
                  "Pick an object around you. Simply bring your attention to how the object feels in your hand, how it looks. Does it make a sound and have a smell?":
                      false
                },
              ],
            )
          ],
        ),
      ),
    );
  }
}
