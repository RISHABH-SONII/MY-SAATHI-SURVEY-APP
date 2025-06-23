import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s10/t3m4s10_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m4s10 extends StatelessWidget {
  T3m4s10({super.key});

  final T3m4s10Controller controller = Get.put(T3m4s10Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Willing to feel Your Emotions",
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
              Get.toNamed(Routes.t3M4S11);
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
              isBold: true,
              content:
                  "Emotions themselves won’t hurt you. But avoiding emotions, fighting them, or insisting they leave can lead you into behaviors that do hurt you.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  " For instance, if you’re anxious about public speaking, you can still give a good presentation despite feeling nervous.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  "But if you impose a rule—“I’m not allowed to feel anxious”—you might skip the presentation and damage your career, or you might turn to substances to calm you in a way that harms your life. ",
            )
          ],
        ),
      ),
    );
  }
}
