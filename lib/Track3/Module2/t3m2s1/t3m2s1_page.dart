import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s1/t3m2s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m2s1 extends StatelessWidget {
  T3m2s1({super.key});

  final T3m2s1Controller controller = Get.put(T3m2s1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Window of Tolerance",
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
              Get.toNamed(Routes.t3M2S2);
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
            Center(
              child: Obx(
                () => ContentProvider(
                    content:
                        "Welcome Back, ${controller.userName.value.capitalizeFirst}!"),
              ),
            ),
            10.kh,
            const ContentProvider(
              content:
                  "I’m glad you’re here, and it’s great that you’re continuing on this journey.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  "The things we talked about on the previous session, hopefully you got to put them to practice! We talked about the power of naming emotions and the way your body communicates information about your emotional state.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  "Today let's learn how to use that to learn about  your “window of tolerance”—the emotional range where you function best without becoming overwhelmed or shut down. By recognizing whether you’re feeling too high (overwhelmed) or too low (numb), you can take small, purposeful steps to return to your optimal state where you are just balanced and make good choices.",
            ),
          ],
        ),
      ),
    );
  }
}
