import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s3/hyperarousalState/hyperarousal_state_page1/hyperarousalState_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class HyperArousalStatePage extends StatelessWidget {
  HyperArousalStatePage({super.key});

  final HyperArousalStateController controller =
      Get.put(HyperArousalStateController());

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
              Get.toNamed(Routes.hyperarousalState2, arguments: "");
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                content:
                    "You might be in a hyperaroused state, where you might feel out of control or overwhelming emotions. Here, stimulating the vagus nerve helps slow your heart rate, lower blood pressure, and reduce overall stress levels.  To do that, You can follow along this humming technique:",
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
                  {"Diaphragmatic Breathing:  ": true},
                  {
                    "Inhale slowly through your nose so your abdomen expands, then exhale slowly through your mouth. ":
                        false
                  },
                ],
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {"Gargling with Water: ": true},
                  {
                    "Gargle with water for 30–60 seconds; the repetitive motion helps activate the nerve fibers in your throat. ":
                        false
                  },
                ],
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {"Splashing Cold Water on Your Face: ": true},
                  {
                    "A quick splash of cold water can trigger a reflex that boosts vagal tone, helping calm your body and mind.":
                        false
                  },
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
