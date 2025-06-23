import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/t2m5s2/t2m5s2_controller.dart';
import 'package:research_app/components/FAQ_questions/faq_questions.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m5s2 extends StatelessWidget {
  T2m5s2({super.key});

  final T2m5s2Controller controller = Get.put(T2m5s2Controller());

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
        padding: const EdgeInsets.only(left: 16.0, bottom: 16.0, right: 16.0),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t2M5S3);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                  content:
                      "Managing negative thoughts and depressing feelings are not easy-  Life throws us a lot of problems in the way of handling it. You might feel like you are just starting to have a grip on things- something happens, and you're back to square one. They can be either external ( someone else's actions, like abuse) or internal ( making a mistake). When a problem arises, there are many possible responses. Some responses solve these problems; others can serve to make things worse."),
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
