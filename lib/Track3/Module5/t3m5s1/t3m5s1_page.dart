import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module5/t3m5s1/t3m5s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T3m5s1 extends StatelessWidget {
  T3m5s1({super.key});

  final T3m5s1Controller controller = Get.put(T3m5s1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Emotional Acceptance",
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
        padding: const EdgeInsets.only(left: 16.0, bottom: 16.0, right: 16.0),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t3M5S2);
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
            Obx(
              () => ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {
                    "Good to see you, ${controller.userName.value.capitalize}! Welcome to the final module of this track. So far, we have learnt how to identify emotions , recognize how you tolerate stress, how to sit with your emotions and still do productive work. Today, we will talk about the last piece in the puzzle- ":
                        false
                  },
                  const {
                    "detaching the emotions from yourself, and eventually accepting the emotions fully.":
                        true
                  },
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
