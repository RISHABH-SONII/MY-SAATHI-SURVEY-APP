import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/t2m5s5/t2m5s5_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m5s5 extends StatelessWidget {
  T2m5s5({super.key});

  final T2m5s5Controller controller = Get.put(T2m5s5Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Maintaining Success",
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
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ContentProvider(
                content:
                    "If the problem is really a problem and cannot be ignored, next question is:"),
            10.kh,
            const ContentProvider(
              content:
                  "can you do something about this situation or is it out of your control?",
            ),
            10.kh,
            GestureDetector(
              onTap: () async {
                if (controller.userId != null &&
                    controller.activityDocRef != null) {
                  controller.isClicked2.value = false;
                  controller.isClicked1.value = true;
                  await controller.screenTimeService.logScreenExit(
                      activityDocRef: controller.activityDocRef!);
                  Get.toNamed(Routes.caseaScreen1, arguments: "");
                } else {
                  showSnackbar("Failed", "Something went wrong");
                }
              },
              child: Obx(
                () => Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 7,horizontal: 10),
                  decoration: BoxDecoration(
                    color: controller.isClicked1.value
                        ? themeColor
                        : scaffoldColor,
                    borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: controller.isClicked1.value
                              ? Colors.transparent
                              : contentTextColor,
                          blurRadius: 0.5,
                        )
                      ]
                  ),
                  child: ContentProvider(
                    fontWeight: FontWeight.w400,
                    content: "a) Out of my Control",
                    color: controller.isClicked1.value
                        ? scaffoldColor
                        : contentTextColor,
                  ),
                ),
              ),
            ),
            10.kh,
            GestureDetector(
              onTap: () async {
                if (controller.userId != null &&
                    controller.activityDocRef != null) {
                  controller.isClicked1.value = false;
                  controller.isClicked2.value = true;
                  await controller.screenTimeService.logScreenExit(
                      activityDocRef: controller.activityDocRef!);
                  Get.toNamed(Routes.casebScreen1, arguments: "");
                } else {
                  showSnackbar("Failed", "Something went wrong");
                }
              },
              child: Obx(
                () => Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 7,horizontal: 10),
                  decoration: BoxDecoration(
                    color: controller.isClicked2.value
                        ? themeColor
                        : scaffoldColor,
                    borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: controller.isClicked2.value
                              ? Colors.transparent
                              : contentTextColor,
                          blurRadius: 0.5,
                        )
                      ]
                  ),
                  child: ContentProvider(
                    fontWeight: FontWeight.w400,
                    content: "b) in my control",
                    color: controller.isClicked2.value
                        ? scaffoldColor
                        : contentTextColor,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
