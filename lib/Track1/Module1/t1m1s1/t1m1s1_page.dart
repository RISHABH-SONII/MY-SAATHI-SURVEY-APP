import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s1/t1m1s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m1s1 extends StatelessWidget {
  T1m1s1({super.key});

  final T1m1s1Controller controller = Get.put(T1m1s1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Thought Patterns",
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
              Get.toNamed(Routes.t1M1S2);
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
              fontSize: 15,
              isRichText: true,
              richTextSegments: [
                {
                  "“Nervousness”, “tension” and many other words are used to signify the worries that we have - the “what ifs”, the absolutes, or “whys”. And some amount of anxiety is actually good (and everyone has it!) \n":
                      false
                },
                {"It helps you to prepare for a task ahead. ": true},
              ],
            ),
            10.kh,
            const ContentProvider(
              fontSize: 15,
              isRichText: true,
              richTextSegments: [
                {
                  "But you know it’s getting too much when you can’t concentrate on the task at hand, or end up doing things that are counter-productive because of these anxieties- so ultimately, ":
                      false
                },
                {"doing the opposite of what it’s supposed to do.": true},
              ],
            ),
          ],
        ),
      ),
    );
  }
}
