import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s1/t2m3s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T2m3s1 extends StatelessWidget {
  T2m3s1({super.key});

  final T2m3s1Controller controller = Get.put(T2m3s1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Values, Pleasure and Mastery",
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
              Get.toNamed(Routes.t2M3S2);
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
            Obx(
              () => ContentProvider(
                  content:
                      "Welcome back, ${controller.userName.value.capitalizeFirst}! This module is designed to help you identify your core values and then make sure your daily activities are in line with them. Understanding what truly matters to you will guide you in choosing tasks that bring a sense of pleasure, mastery, and fulfillment."),
            ),
          ],
        ),
      ),
    );
  }
}
