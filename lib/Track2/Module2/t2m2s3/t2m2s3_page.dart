import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module2/t2m2s3/t2m2s3_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m2s3 extends StatelessWidget {
  T2m2s3({super.key});

  final T2m2s3Controller controller = Get.put(T2m2s3Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Activity Monitoring",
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
              Get.toNamed(Routes.t2M2S4);
            }
            else{
            showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                content:
                    "Now, the arrows indicate your mood- how a certain activity is making you feel. You might immediately not know what it's making you feel, and that's okay, you can revisit that activity later when you realize how it's making you feel.",
              ),
              const ContentProvider(
                content:
                    " You might see some paradoxical things- feeling good or neutral while doing an activity (e.g- eating something sweet and fatty in large amount) but feeling negative about it a bit later (sugar crash). Similarly, feeling uncomfortable while doing certain things, but feeling good about it later on. (through an assignment even if you hate it, but later feel good about it because you completed it.)",
              ),
              20.kh,
              Image.asset(
                "assets/images/activityTrackerImage.jpg",
                scale: 0.25,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
