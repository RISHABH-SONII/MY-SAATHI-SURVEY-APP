import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s1/t1m5s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m5s1 extends StatelessWidget {
  T1m5s1({super.key});

  final T1m5s1Controller controller = Get.put(T1m5s1Controller());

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
              Get.toNamed(Routes.t1M5S2);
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
                    'Welcome to the final module in this track! So far, you’ve practiced identifying thought traps, relaxation skills, reshaping unhelpful thoughts, and small, value-aligned steps to cut down on avoidant behaviors.'),
            10.kh,
            const ContentProvider(
              content:
                  'Today, we will learn how to keep this momentum going. Let\'s learn more on how to treat yourself with compassion (even when anxiety flares up) and how to keep your progress steady. Think of it as giving your mind a big, friendly hug while building a lasting “maintenance plan" to manage any crisis.',
            ),
          ],
        ),
      ),
    );
  }
}
