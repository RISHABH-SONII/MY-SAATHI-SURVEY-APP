import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s2/t2m3s2_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m3s2 extends StatelessWidget {
  T2m3s2({super.key});

  final T2m3s2Controller controller = Get.put(T2m3s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Values",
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
              Get.toNamed(Routes.t2M3S3);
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
                    "We hope you have been able to try Activity Monitoring. In this session we will learn how to intentionally set activities and take it a step further which is aligned to what you want out of life. This will help you change the way you feel by making small changes in your behavior/activities-as we have already seen how that can change a downwards spiral in module 1."),
            10.kh,
            const ContentProvider(
              content: "So, let's get into it!",
            ),
          ],
        ),
      ),
    );
  }
}
