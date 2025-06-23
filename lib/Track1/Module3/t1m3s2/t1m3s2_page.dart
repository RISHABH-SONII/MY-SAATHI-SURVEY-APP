import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s2/t1m3s2_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m3s2 extends StatelessWidget {
  T1m3s2({super.key});

  final T1m3s2Controller controller = Get.put(T1m3s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Challenging Negative Thoughts",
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
              Get.toNamed(Routes.t1M3S3);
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
                    'You might think “Just thinking positively about everything doesn’t work!” and that’s true! Reframing them isn’t about blind optimism—it’s about staying realistic without spiraling into worst-case scenarios. Let’s work together to develop a balanced perspective that respects what you’re feeling while reducing worry or those pesky automatic negative thoughts. '),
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
