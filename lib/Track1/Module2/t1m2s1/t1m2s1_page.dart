import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module2/t1m2s1/t1m2s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m2s1 extends StatelessWidget {
  T1m2s1({super.key});

  final T1m2s1Controller controller = Get.put(T1m2s1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Muscle Relaxation",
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
              //     controller.userId!, "track-1", "module-2", "screen-1");
              Get.toNamed(Routes.t1M2S2);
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
            Obx(() => ContentProvider(
                  content:
                      "Hey, ${controller.userName.value.capitalizeFirst}! Good to see you here.",
                )),
            10.kh,
            const ContentProvider(
                content:
                    "Today we are going to learn how to relax to deal with anxiety and worries. Often, our bodies carry the weight of our worries, and by learning to relax our muscles, you can send a powerful signal to your mind that it’s safe to be calm."),
          ],
        ),
      ),
    );
  }
}
