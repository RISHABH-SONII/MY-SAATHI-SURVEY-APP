import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module1/t1m1s7/t1m1s7_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m1s7 extends StatelessWidget {
  T1m1s7({super.key});

  final T1m1s7Controller controller = Get.put(T1m1s7Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Identifying Thought Traps",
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
              controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t1M1S8);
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
              Center(
                child: Obx(() => ContentProvider(
                    content:
                        "Great Job, ${controller.userName.value.capitalizeFirst}!")),
              ),
              10.kh,
              const ContentProvider(
                content:
                    "Now you can start noticing whenever you suspect a thought trap might be at play in your day to day life. Then try to jot down a few details about it here. Try to catch this pattern: ",
              ),
              10.kh,
              Image.asset("assets/images/t1M1S8_image.png"),
              10.kh,
              const ContentProvider(
                content:
                    "The situation or an event usually occurs first to set forth this cycle- however, these keep on reinforcing one another once the ball is rolling. This chain seems common sense and \"catchable\", but you would be surprised with how much it sneaks in and affects a lot of your decisions in life. Let's try it once with something that’s been on your mind recently, or at the present.",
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
      ),
    );
  }
}
