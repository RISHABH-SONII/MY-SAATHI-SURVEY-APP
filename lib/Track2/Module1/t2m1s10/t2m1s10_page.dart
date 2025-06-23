import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s10/t2m1s10_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m1s10 extends StatelessWidget {
  T2m1s10({super.key});

  final T2m1s10Controller controller = Get.put(T2m1s10Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Identifying Vicious Cycles",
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
                  controller.answer3.text,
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
                Get.toNamed(Routes.t2M1S11);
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
                      "Recognizing these cycles is the first step in reversing them. Let’s brainstorm one or two small changes you could make at any point in these cycles to potentially shift the outcome.",
                ),
                10.kh,
                ContentProvider(
                  content: controller.questions[0],
                ),
                10.kh,
                CommonTextField(
                  hintText:
                      "\"I could go the gym to work my stress out instead of getting tempted to smoke.\"",
                  controller: controller.answer1,
                ),
                10.kh,
                ContentProvider(
                  content: controller.questions[1],
                ),
                10.kh,
                CommonTextField(
                  hintText:
                      "\"I could ask for help from family or anyone else that support me to help with my problems..\"",
                  controller: controller.answer2,
                ),
                10.kh,
                ContentProvider(
                  content: controller.questions[2],
                ),
                10.kh,
                CommonTextField(
                  hintText:
                      "\"I will feel better about myself, maybe better at placements.. my sleep will be maybe better too.\"",
                  controller: controller.answer3,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
