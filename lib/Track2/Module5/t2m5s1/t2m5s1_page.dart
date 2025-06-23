import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/t2m5s1/t2m5s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m5s1 extends StatelessWidget {
  T2m5s1({super.key});

  final T2m5s1Controller controller = Get.put(T2m5s1Controller());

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
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t2M5S2);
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
                    "Welcome to the final module in this track! So far, you’ve practiced identifying negativity cycles, finding out what activities you enjoy and which ones give you a sense of mastery and pleasure, and how to act according to your values."),
            10.kh,
            const ContentProvider(
              content:
                  "Today, we will talk more about how to keep this momentum going.  If things have changed for you for the better, it might be tempting to think \"I'm all good!\". However, good mental health is also about sustaining this \"feeling good\" part, and that takes awareness, practicing the skills we have already been learning, and knowing where our common obstacles are.",
            ),
          ],
        ),
      ),
    );
  }
}
