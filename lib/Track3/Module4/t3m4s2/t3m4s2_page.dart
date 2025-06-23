import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s2/t3m4s2_controller.dart';
import 'package:research_app/components/SUD_Scale/sudScale.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/user_preferences.dart';

class T3m4s2 extends StatelessWidget {
  T3m4s2({super.key});

  final T3m4s2Controller controller = Get.put(T3m4s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Let's Do a Quick check-in",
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
              await UserPref()
                  .setSliderValue(controller.service.sliderValue.value);
              controller.service.sliderValue.value = 0.0;
              Get.toNamed(Routes.t3M4S3);
            }
            else{
              controller.service.sliderValue.value = 0.0;
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SudScale(
              sudContent:
                  "Before starting the next activity, let's record your current levels of distress . This helps in letting you know how you are faring before and after a relaxation technique or other activities that manages your issues. Just rate whatever you feel closest to- no need to be too precise about it.")),
    );
  }
}
