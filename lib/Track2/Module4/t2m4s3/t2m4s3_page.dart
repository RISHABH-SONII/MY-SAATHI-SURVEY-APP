import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module4/t2m4s3/t2m4s3_controller.dart';
import 'package:research_app/components/SUD_Scale/sudScale.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/user_preferences.dart';

class T2m4s3 extends StatelessWidget {
  T2m4s3({super.key});

  final T2m4s3Controller controller = Get.put(T2m4s3Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Enjoyment Experiments",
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
              Get.toNamed(Routes.t2M4S4);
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
            SudScale(
              sudContent:
                  "Before you start, take a moment to predict how enjoyable this activity will be for you. On a scale from 0 (not enjoyable at all) to 10 (extremely enjoyable), what number best represents your expectation?",
              isScaleValueExplain: false,
              isDashValue: true,
              isLearnMoreButtonVisible: false,
            ),
          ],
        ),
      ),
    );
  }
}
