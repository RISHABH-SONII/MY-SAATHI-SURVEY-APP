import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module1/t3m1s11/t3m1s11_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m1s11 extends StatelessWidget {
  T3m1s11({super.key});

  final T3m1s11Controller controller = Get.put(T3m1s11Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Emotions",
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
              Get.offAllNamed(Routes.track3Detail);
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
                  "and we are at the end of module 1! Hopefully, that made some things about yourself a bit more clear.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  "The body scan with naming emotions, if regularly done, can help in being able to 'see' your feelings more clearly and set goals for what kind of emotions you are wanting to regulate.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  "When you are actively labelling an emotion, it takes the overwhelming-ness out of it a bit. Makes you think of if the intensity (or lack thereof) of feelings are proportionate or appropriate for the situation as well. Keep on practicing, and let's meet again for new techniques and learning about yourself!",
            ),
          ],
        ),
      ),
    );
  }
}
