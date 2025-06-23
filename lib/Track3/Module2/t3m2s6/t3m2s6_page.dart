import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s6/t3m2s6_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m2s6 extends StatelessWidget {
  T3m2s6({super.key});

  final T3m2s6Controller controller = Get.put(T3m2s6Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Widening you window Tolerance",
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
              Get.toNamed(Routes.t3M2S9);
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
                    "Widening your window of tolerance can be done in multiple ways, all of which can be found on this app."),
            10.kh,
            const ContentProvider(
              content:
                  "You can find and use the mindfulness meditation practices, which help with controlling how you react in face of stress.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  "When it comes to deal with self critical and negative thoughts which reduces your stress tolerance, you might want to go through some modules of our \"managing worry\" track.",
            ),
            20.kh,
            const ContentProvider(
              content:
                  "We can also look at what our positive psychological skills that we are using to cope with stress. We have worksheets that address the same- you can take a look at \"self affirmation\" or \" building healthy habits\" or \"building resilience to get a kickstart on it.",
            ),
            20.kh,
            CommonButton(
                btnText: "Managing Worry",
                onTap: () {
                  Get.toNamed(Routes.trackDetail);
                }),
            CommonButton(
                btnText: "Mindfulness Practices",
                onTap: () {
                  Get.toNamed(Routes.videoPlaylist,
                      arguments: {"playListName": "Mindfulness Practices"});
                }),
            CommonButton(
                btnText: "Interactive Worksheets",
                onTap: () {
                  Get.toNamed(Routes.informativeWorksheets);
                }),
          ],
        ),
      ),
    );
  }
}
