import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s3/hypoarousalState/hypoarousal_state_page2/hypoarousalState_controller2.dart';
import 'package:research_app/components/SUD_Scale/sudScale.dart';
import 'package:research_app/components/SUD_Scale/sudScale_service.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/user_preferences.dart';

class HypoArousalStatePage2 extends StatelessWidget {
  HypoArousalStatePage2({super.key});

  final HypoArousalStateController2 controller =
      Get.put(HypoArousalStateController2());
  final SudScaleService service = Get.find<SudScaleService>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Activating Your Body & Senses",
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
        padding: const EdgeInsets.all(16.0),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              await UserPref().setSliderValue(service.sliderValue.value);
              service.sliderValue.value = 0.0;
              Get.toNamed(Routes.t3M2S4);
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
                  "Hopefully you tried some of the activities! let us know how it made you feel. Do you think you felt more connected to your mind, body and environment?",
              useCustomContent: true,
              isLearnMoreButtonVisible: false,
            ),
          ],
        ),
      ),
    );
  }
}
