import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module2/t1m2s2/t1m2s2_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m2s2 extends StatelessWidget {
  T1m2s2({super.key});

  final T1m2s2Controller controller = Get.put(T1m2s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Muscle Relaxation",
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
        padding: const EdgeInsets.only(left: 16.0, bottom: 16.0, right: 16.0),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              // controller.screenTimeService.logScreenExit(
              //     controller.userId!, "track-1", "module-2", "screen-2");
              Get.toNamed(Routes.t1M2S3);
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
                    "Most often when we are anxious, our muscles get tense without us being aware of it. In fact, people with anxiety and stress tend to have a higher levels of bodily tension. We don't tend to notice as we get used to it but it requires a lot of effort- resulting in getting tired more quickly."),
            10.kh,
            const ContentProvider(
              content:
                  "So, working on relaxing our muscles can actually reduce anxiety considerably over time- because anxiety and relaxation are opposite responses that can’t occur together.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  "Now, let's try doing that! It is recommended to be in a calm space with no other distractions to do this activity.",
            ),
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
