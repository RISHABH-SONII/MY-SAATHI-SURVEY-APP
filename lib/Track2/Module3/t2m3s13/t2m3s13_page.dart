import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s13/t2m3s13_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/components/reminder_setting_activity/reminder_setting_activity_service.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m3s13 extends StatelessWidget {
  T2m3s13({super.key});

  final T2m3s13Controller controller = Get.put(T2m3s13Controller());
  final ReminderSettingActivityService service =
      Get.find<ReminderSettingActivityService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Set Reminders and Goals",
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
              Get.offAllNamed(Routes.track2Detail);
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
                    "And that's it! Keep on coming back to rate your scheduled activities with pleasure and mastery points and see the shift in your mood :) It's quite important to remember to do this- would you want to set reminders that go out periodically to you to come rate it?"),
            10.kh,
            CommonButton(
                btnText: "Set Goals",
                onTap: () {
                  Get.offAllNamed(Routes.dashBoardScreen, arguments: 3);
                }),
            5.kh,
            CommonButton(
                btnText: "Set Reminder",
                onTap: () {
                  service.showAddGoalDialog(context, "track2");
                }),
          ],
        ),
      ),
    );
  }
}
