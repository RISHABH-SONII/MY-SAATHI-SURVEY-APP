import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s1/t1m3s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T1m3s1 extends StatelessWidget {
  T1m3s1({super.key});

  final T1m3s1Controller controller = Get.put(T1m3s1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Challenging Negative Thoughts",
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
              Get.toNamed(Routes.t1M3S2);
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
                      'Welcome back, ${controller.userName.value.capitalizeFirst}! In module 1, you discovered how certain mental shortcuts—“thought traps”—can fuel anxiety and keep you stuck in unhelpful cycles. Today, we’ll take the next step by looking at how to challenge those traps head-on, so they stop taking over your decisions and how you lead your life! We will learn how to do Cognitive reframing which will help you shift your perspective on a situation, thought, or belief to view it in a more positive, neutral, or constructive way.'),
            ),
          ],
        ),
      ),
    );
  }
}
