import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s3/t3m2s3_controller.dart';
import 'package:research_app/components/SUD_Scale/sudScale.dart';
import 'package:research_app/components/SUD_Scale/sudScale_service.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';
import 'package:research_app/utils/user_preferences.dart';

class T3m2s3 extends StatelessWidget {
  T3m2s3({super.key});

  final T3m2s3Controller controller = Get.put(T3m2s3Controller());
  final SudScaleService service = Get.find<SudScaleService>();

  // final SudScaleController sudScaleController = Get.put(SudScaleController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Window of Tolerance",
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
              await UserPref().setSliderValue(service.sliderValue.value);
              double sliderValue = await UserPref().getSliderValue();
              print("sliderValue: $sliderValue");
              if (sliderValue >= 0 && sliderValue <= 4) {
                Get.toNamed(Routes.hypoarousalState);
              } else if (sliderValue > 4 && sliderValue <= 7) {
                Get.toNamed(Routes.middleState);
              } else {
                Get.toNamed(Routes.hyperarousalState);
              }
              service.sliderValue.value = 0.0;
            }
            else{
              service.sliderValue.value = 0.0;
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset("assets/images/window_of_tolerance_sud_img.png"),
              10.kh,
              SudScale(
                isLearnMoreButtonVisible: false,
                useCustomContent: true,
                sudContent:
                    "Look at this image. On a scale from 0 to 10, where do you feel you are right now?",
              )
            ],
          ),
        ),
      ),
    );
  }
}
