import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module2/t1m2s6/t1m2s6_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/components/reminder_setting_activity/reminder_setting_activity_service.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m2s6 extends StatelessWidget {
  T1m2s6({super.key});

  final T1m2s6Controller controller = Get.put(T1m2s6Controller());
  final ReminderSettingActivityService service =
      Get.find<ReminderSettingActivityService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "All done!",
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
              // controller.screenTimeService.logScreenExit(
              //     controller.userId!, "track-1", "module-2", "screen-6");
              Get.toNamed(Routes.t1M2S7);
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
                    "To get better at doing this and reaping the maximum benefits, it's really important to practice this technique atleast everyday, at a place that's a bit quiet with nothing to distract you. We really recommend it."),
            10.kh,
            CommonButton(
                btnText: "Set Reminder",
                onTap: () {
                  service.showAddGoalDialog(context, "track1");
                }),
          ],
        ),
      ),
    );
  }
}
