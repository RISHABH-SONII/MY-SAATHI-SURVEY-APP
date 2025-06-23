import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s2/t3m2s2_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m2s2 extends StatelessWidget {
  T3m2s2({super.key});

  final T3m2s2Controller controller = Get.put(T3m2s2Controller());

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
              Get.toNamed(Routes.t3M2S3);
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
                  {
                    "Imagine a fan in your room with a regulator controlling its speed. When the fan is set just right, the air feels comfortable and pleasant, letting you go about your day in a calm, focused way. That’s similar to your “comfort zone” or window of tolerance. If the fan speed is too high, the strong airflow can create chaos—things blow around and you’re distracted or frazzled. Emotionally, that’s ":
                        false
                  },
                  {
                    "hyperarousal, where you might feel overwhelmed, anxious, or on edge.":
                        true
                  },
                ],
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {
                    "On the other hand, if the fan speed is turned way down, the air grows stale and stuffy. This parallels ":
                        false
                  },
                  {
                    "hypoarousal—a sense of numbness, detachment, or emotional flatness. ":
                        true
                  },
                  {
                    "Repeated stress, anxious and negative mood can disrupt your “fan regulator,” making it harder for you to stay in that optimal zone. These factor cause something called ":
                        false
                  },
                  {"Emotional Dysregulation ": true},
                  {"- throwing you out of your window of tolerance.": false},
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
