import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s2/t1m5s2_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T1m5s2 extends StatelessWidget {
  T1m5s2({super.key});

  final T1m5s2Controller controller = Get.put(T1m5s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Self Compassion",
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
              // controller.screenTimeService.logScreenExit(controller.userId!, "track-1", "module-5", "screen-2");
              Get.toNamed(Routes.t1M5S3);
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
                  'For a lot of us, worries stem from negative self commentaries about our actions, how we react to situations and so on. This chatter can be so familiar that we barely notice it—it’s like background noise you assume is normal. But the truth is, that voice isn’t always an accurate guide. It’s an overprotective mechanism, pushing you to avoid mistakes or protecting you from hurt.',
            ),
          ],
        ),
      ),
    );
  }
}
