import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module5/t3m5s2/t3m5s2_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m5s2 extends StatelessWidget {
  T3m5s2({super.key});

  final T3m5s2Controller controller = Get.put(T3m5s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Emotional Acceptance",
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
              Get.toNamed(Routes.t3M5S3);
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
                isRichText: true,
                richTextSegments: [
                  {"Emotional acceptance ": true},
                  {
                    "is the skill of allowing feelings to exist without trying to judge, suppress, or immediately change them. Instead of labeling an emotion as good or bad, acceptance invites us to recognize:  ":
                        false
                  },
                  {
                    "“This is the emotion I’m feeling right now, and it is valid simply by virtue of existing.”  ":
                        true
                  },
                ],
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {
                    "This also doesn't mean that you ARE that specific emotion. ":
                        true
                  },
                  {"There is a ": false},
                  {"gap ": true},
                  {
                    "between your feelings and thoughts and how you react in the world, in which ":
                        false
                  },
                  {"YOU observe and make a decision. ": true},
                  {
                    "This process feels very automatic, it's hard to realize it's even happening. This is where this skill comes in. ":
                        false
                  },
                ],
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
