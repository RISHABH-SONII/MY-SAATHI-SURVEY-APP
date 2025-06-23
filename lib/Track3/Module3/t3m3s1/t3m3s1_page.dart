import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module3/t3m3s1/t3m3s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m3s1 extends StatelessWidget {
  T3m3s1({super.key});

  final T3m3s1Controller controller = Get.put(T3m3s1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "learning to RESISTT",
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
              Get.toNamed(Routes.t3M3S2);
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
                    "Welcome back! So far, you’ve learned how to tune in to your body and understand your window of tolerance. Hopefully you've been steadily working on your emotional health by practicing the skills we have learnt."),
            10.kh,
            const ContentProvider(
                content:
                    "However,  there are moments when life throws you a really tough test and it feels like all your hard work suddenly slips away. When your usual strategies aren't enough, having a specific technique to lean on can make all the difference. Today, we’re going to learn a powerful method that helps prevent overwhelming emotions from consuming you—so you can function even in your most challenging moments."),
          ],
        ),
      ),
    );
  }
}
