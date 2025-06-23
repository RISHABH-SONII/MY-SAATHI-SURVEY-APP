import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s5/t2m1s5_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/appTheme/appTextTheme.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m1s5 extends StatelessWidget {
  T2m1s5({super.key});

  final T2m1s5Controller controller = Get.put(T2m1s5Controller());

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
                Get.toNamed(Routes.t2M1S6);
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
                _buildStyledText(controller.questions[0]),
                10.kh,
                CommonTextField(
                  hintText: "\"I messed up big time with placements.\"",
                  controller: controller.answer1,
                ),
                15.kh,
                _buildStyledText(controller.questions[1]),
                10.kh,
                CommonTextField(
                  hintText:
                      "\"I feel it will always be like this,i will not get a job. i feel angry at myself. my head is bursting.\"",
                  controller: controller.answer2,
                ),
                15.kh,
                _buildStyledText(controller.questions[2]),
                10.kh,
                CommonTextField(
                  hintText:
                      "\"I had way too many cigarettes to help with the stress.\"",
                  controller: controller.answer3,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStyledText(String text) {
    List<String> boldWords = [
      "What Happened?",
      "How does that make you feel inside?",
      "What You Do (or Don’t Do)",
      "This can also include things that you wanted to do but didn’t do. ( e.g- i wanted to confront her, but i didn’t.)"
    ];

    List<TextSpan> spans = [];
    String remainingText = text;

    for (String word in boldWords) {
      int index = remainingText.indexOf(word);
      if (index != -1) {
        spans.add(
            TextSpan(text: remainingText.substring(0, index))); // Normal text
        spans.add(TextSpan(
            text: word,
            style: smallTextRegular.copyWith(
              fontSize: 15,
              letterSpacing: 0,
              fontWeight: FontWeight.bold,
              color: contentTextColor,
            ))); // Bold text
        remainingText = remainingText.substring(index + word.length);
      }
    }

    spans.add(TextSpan(text: remainingText)); // Append remaining text

    return RichText(
      textAlign: TextAlign.justify,
      text: TextSpan(
        style: smallTextRegular.copyWith(
            fontSize: 15,
            letterSpacing: 0,
            fontWeight: FontWeight.normal,
            color: contentTextColor,
            height: 1.5),
        children: spans,
      ),
    );
  }
}
