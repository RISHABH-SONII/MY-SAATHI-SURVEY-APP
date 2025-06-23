import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/t2m5s10/t2m5s10_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T2m5s10 extends StatelessWidget {
  T2m5s10({super.key});

  final T2m5s10Controller controller = Get.put(T2m5s10Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "All Done",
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
              Get.offAllNamed(Routes.track2Detail, arguments: "");
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ContentProvider(
                content:
                    "Great job! By challenging negative narratives, celebrating your strengths, and committing to self-compassion, you’ve taken powerful steps toward recognizing your true worth. Remember, your value isn’t determined by fleeting negative thoughts—it’s inherent and enduring. Keep using these tools to guide you, and know that every positive step you take brings you closer to a fulfilling, empowered life.”"),
          ],
        ),
      ),
    );
  }
}
