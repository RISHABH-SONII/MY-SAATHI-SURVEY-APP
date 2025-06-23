import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s5/t1m4s5_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m4s5 extends StatelessWidget {
  T1m4s5({super.key});

  final T1m4s5Controller controller = Get.put(T1m4s5Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Avoidance",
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
              Get.toNamed(Routes.t1M4S6);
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
            const ContentProvider(
                content:
                    "Awesome work so far! You’ve pinpointed which situations you avoid and the reasons behind it—maybe fear of failure, judgment, or an overwhelming sense of dread. Even if you are not completely clear on the 'why'- that's also okay!"),
            10.kh,
            const ContentProvider(
                content:
                    "For now, Instead of trying to push away or battle your anxious feelings, we’ll practice noticing and accepting them as they are. This doesn’t mean you like them, but you acknowledge them as part of your current experience."),
          ],
        ),
      ),
    );
  }
}
