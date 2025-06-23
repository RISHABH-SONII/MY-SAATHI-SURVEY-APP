import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module3/t3m3s2/t3m3s2_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T3m3s2 extends StatelessWidget {
  T3m3s2({super.key});

  final T3m3s2Controller controller = Get.put(T3m3s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "learning to RESISTT",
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
              Get.toNamed(Routes.t3M3S3);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ContentProvider(
              isRichText: true,
              richTextSegments: [
                {"Let's learn the ": false},
                {"RESISTT technique": true},
                {
                  "—a set of seven practical steps—to help you manage these feelings. By reframing your situation, distracting yourself, seeking social support, engaging in safe intense sensations, “shutting out” distressing environments, cultivating neutral thoughts, and taking breaks, you can interrupt the cycle of negative reactions.":
                      false
                },
              ],
            ),
          ],
        ),
      ),
    );
  }
}
