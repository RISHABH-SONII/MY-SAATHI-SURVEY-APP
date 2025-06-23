import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s1/t3m4s1_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m4s1 extends StatelessWidget {
  T3m4s1({super.key});

  final T3m4s1Controller controller = Get.put(T3m4s1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "To Sit with Your Emotions",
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
              Get.toNamed(Routes.t3M4S2);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                  content:
                      "Welcome back! So far, you’ve learned how to tune in to your body and understand your window of tolerance, also strategy for how to respond in critical situation. Hopefully you've been practicing these skills as it will be useful for today's module - we will go much more deeper and get to know how to be okay with uncomfortable emotions in life."),
              10.kh,
              const ContentProvider(
                content:
                    "Today we will learn the skill of willingness—the art of sitting with your emotions rather than fighting them. Instead of trying to push away painful feelings, you’ll practice acknowledging them, getting curious about their sensations, and learning how to let them be, so you can redirect your energy toward what truly matters in your life.",
              ),
              10.kh,
              const HeadingProvider(content: "Frequently asked questions"),
              10.kh,
              FaqQuestions(header: "FAQ's", questions: controller.faqList),
            ],
          ),
        ),
      ),
    );
  }
}
