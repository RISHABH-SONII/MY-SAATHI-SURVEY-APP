import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s11/t1m5s11_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m5s11 extends StatelessWidget {
  T1m5s11({super.key});

  final T1m5s11Controller controller = Get.put(T1m5s11Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Maintaining Progress",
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
                List<String> collectedAnswers = [
                  controller.answer1.text,
                  controller.answer2.text,
                ];
                Map<int, String> questionMap = {};
                Map<int, String> answerMap = {};

                for (int i = 0; i < controller.questions.length; i++) {
                  questionMap[i + 1] = controller.questions[i];
                  answerMap[i + 1] =
                      i < collectedAnswers.length ? collectedAnswers[i] : "";
                }
                await controller.screenTimeService.logScreenExit(
                  activityDocRef: controller.activityDocRef!,
                  questions: questionMap,
                  answers: answerMap,
                );
                Get.toNamed(Routes.t1M5S12);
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
                        "Alongside habits, knowing your social circle- who is actually supportive of you also helps in situations when you are low. It might be that holding on to certain commitments or relationships is secretly ramping up your anxiety. This can be anything from taking on too many extra work tasks to staying in unhelpful group chats that make you feel worse."),
                20.kh,
                ContentProvider(
                  isBold: true,
                  content: controller.questions[0],
                ),
                10.kh,
                CommonTextField(
                  controller: controller.answer1,
                ),
                20.kh,
                ContentProvider(
                  isBold: true,
                  content: controller.questions[1],
                ),
                10.kh,
                CommonTextField(
                  controller: controller.answer2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
