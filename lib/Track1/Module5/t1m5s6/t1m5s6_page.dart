import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s6/t1m5s6_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m5s6 extends StatelessWidget {
  T1m5s6({super.key});

  final T1m5s6Controller controller = Get.put(T1m5s6Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Working With Inner Critic",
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
                    answers: answerMap);
                Get.toNamed(Routes.t1M5S7);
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
                ContentProvider(
                  fontSize: 15,
                  content: controller.questions[0],
                ),
                10.kh,
                CommonTextField(
                  controller: controller.answer1,
                  hintText:
                      "Grumbly says that “I’m trying to stop you from embarrassing yourself,” “I don’t want you to fail again.”",
                ),
                20.kh,
                ContentProvider(
                  fontSize: 15,
                  content: controller.questions[1],
                ),
                10.kh,
                CommonTextField(
                  controller: controller.answer2,
                  hintText:
                      '"It seems that you are afraid and anxious of what\'s to come. It seems that you are worried. But it\'s okay, i will be fine. I can handle this. Thank you though, I know you worry because you care for me."',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
