import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module2/t1m2s7/t1m2s7_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T1m2s7 extends StatelessWidget {
  T1m2s7({super.key});

  final T1m2s7Controller controller = Get.put(T1m2s7Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Take a Moment to Reflect..",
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
          btnText: "Finish",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              // controller.screenTimeService.logScreenExit(controller.userId!, "track-1", "module-2", "screen-7");
              Get.offAllNamed(Routes.trackDetail);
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
                    'Great job! By practicing Muscle Relaxation, you’re building a stronger foundation for future exercises. These skills are your go-to whenever anxiety spikes—give them a try any time you feel tense or overwhelmed. Next time we will tackle some advanced technique to manage worry with you relaxed, calm and cool. See you soon!'),
          ],
        ),
      ),
    );
  }
}
