import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s3/t3m4s3_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m4s3 extends StatelessWidget {
  T3m4s3({super.key});

  final T3m4s3Controller controller = Get.put(T3m4s3Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "To Sit with Your Emotions",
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Obx(() => ContentProvider(
            //       content: controller.countdown.value > 0
            //           ? "Button will be enabled in ${controller.countdown.value} seconds"
            //           : "You can proceed now!",
            //     )),
            // 10.kh,
            Obx(
              () => CommonButton(
                btnText: "Let's move on",
                onTap: controller.isButtonEnabled.value
                    ? () async {
                        if (controller.userId != null &&
                            controller.activityDocRef != null) {
                          await controller.screenTimeService.logScreenExit(
                              activityDocRef: controller.activityDocRef!);
                          Get.toNamed(Routes.t3M4S4);
                        }else{
                          showSnackbar("Failed", "Something went wrong");
                        }
                      }
                    : null,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ContentProvider(
                content:
                    "Let's start with a simple breathing exercise first. You will see couple of thoughts or feelings moving about in you. Notice them. Just notice."),
            10.kh,
            Image.asset("assets/gif/m4Gif.gif"),
          ],
        ),
      ),
    );
  }
}
