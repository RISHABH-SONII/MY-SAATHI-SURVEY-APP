import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s4/t1m1s4_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m1s4 extends StatelessWidget {
  T1m1s4({super.key});

  final T1m1s4Controller controller = Get.put(T1m1s4Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Thought Patterns",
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
              Get.toNamed(Routes.t1M1S5);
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
            // ContentProvider(
            //     content:
            //     "This doesn't mean we are looking to put a positive spin on everything just for the sake of it, nor is it meant to invalidate the very real problems that can happen in everyday life. you are allowed to have anxious feelings when you are having these thoughts. What practicing this will help is being aware of how we are making decisions in life and then determine what actions might best serve us."),
            const ContentProvider(
              letterSpacing: 0,
              content:
                  "This doesn't mean we are looking to put a positive spin on everything just for the sake of it. We’re not trying to sugarcoat real problems. And we’re definitely not saying you shouldn’t feel anxious.",
            ),
            5.kh,
            const ContentProvider(
              isBold: true,
              content: "You’re allowed to feel what you feel.",
            ),
            5.kh,
            const ContentProvider(
              letterSpacing: 0,
              content:
                  "What this practice helps with is awareness—noticing how your thoughts shape your decisions, and figuring out what actions actually serve you best.",
            )
          ],
        ),
      ),
    );
  }
}
