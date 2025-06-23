import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s11/t2m1s11_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T2m1s11 extends StatelessWidget {
  T2m1s11({super.key});

  final T2m1s11Controller controller = Get.put(T2m1s11Controller());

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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CommonButton(
              btnText: "Check out the Managing Worry track",
              onTap: () async {
                Get.offAllNamed(Routes.trackDetail);
              },
            ),
            CommonButton(
              btnText: "Next",
              onTap: () async {
                if (controller.userId != null &&
                    controller.activityDocRef != null) {
                  await controller.screenTimeService.logScreenExit(
                      activityDocRef: controller.activityDocRef!);
                  Get.toNamed(Routes.t2M1S12);
                } else {
                  showSnackbar("Failed", "Something went wrong");
                }
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
                () => ContentProvider(
                  content:
                      "Good job, ${controller.userName.value.capitalizeFirst}! Being aware of these cycles lets you know what's something small you can do to not spiral downwards even further. We know a big barrier to this can be the fact that you might not even feel like  taking that action, even if you know it will be good for you. To understand the nature of negative thoughts even better, You may want to try module 1 and module 3 of the \"managing worry\" track.",
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
