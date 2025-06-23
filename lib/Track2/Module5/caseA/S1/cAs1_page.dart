import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S1/cAs1_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class CaS1Page extends StatelessWidget {
  CaS1Page({super.key});

  final CaS1Controller controller = Get.put(CaS1Controller());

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
              Get.toNamed(Routes.caseaScreen2);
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
                  "There are often things in life that are out of our control. For example, if loss of a friend or a family member, or failure at a task.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  "In these situations, it is important to practice something called \"radical acceptance.\" This is the practice of fully acknowledging and embracing reality as it is—without trying to change or fight it, even if it’s painful or uncomfortable. It means recognizing the facts of a situation, accepting that you cannot alter the past or certain external events, and allowing yourself to experience your emotions without judgment. This approach can reduce additional suffering that often comes from resisting reality, freeing up energy to focus on what you can change.",
            ),
            10.kh,
            const HeadingProvider(content: "Frequently asked questions"),
            10.kh,
            FaqQuestions(header: "FAQ's", questions: controller.faqList),
          ],
        ),
      ),
    );
  }
}
