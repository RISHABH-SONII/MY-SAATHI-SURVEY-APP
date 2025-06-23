import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s2/t1m4s2_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m4s2 extends StatelessWidget {
  T1m4s2({super.key});

  final T1m4s2Controller controller = Get.put(T1m4s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Avoidance",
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
              Get.toNamed(Routes.t1M4S3);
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
                    'Anxiety may affect your performance, especially in areas that require concentration or skill, such as reading, doing a difficult task, or giving a speech. Anxiety can also influence behavior in another way where you avoid situations or places in which you have experienced anxiety or think you might experience anxiety in. We call this avoidance behavior.'),
            10.kh,
            const ContentProvider(
                content:
                    'For example, Some of us spend time over analyzing and worrying about a problem and postpone making decisions because the problem at hand causes anxiety. This paradoxically ends up reinforcing the behaviour because temporarily we feel safer and don\'t have to face something that\'s making us fearful.'),
            10.kh,
            const HeadingProvider(
              content: 'Frequently asked questions',
            ),
            10.kh,
            FaqQuestions(header: "FAQ's", questions: controller.faqList),
          ],
        ),
      ),
    );
  }
}
