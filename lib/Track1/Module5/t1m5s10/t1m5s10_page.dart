import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s10/t1m5s10_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/appTheme/appTextTheme.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m5s10 extends StatelessWidget {
  T1m5s10({super.key});

  final T1m5s10Controller controller = Get.put(T1m5s10Controller());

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
                  answers: answerMap,
                );
                Get.toNamed(Routes.t1M5S11);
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
                      "Let's figure out some of things you already are doing. Let's keep on ":
                          false
                    },
                    {"growing ": true},
                    {"the habits that lift you up and ": false},
                    {"pruning ": true},
                    {
                      "the ones that drag you down. Think of it like spring cleaning for your daily routines! In the two boxes below, list ":
                          false
                    },
                    {"1–3 items ": true},
                    {"each": false},
                  ],
                ),
                20.kh,
                _buildStyledText(controller.questions[0]),
                10.kh,
                CommonTextField(
                  controller: controller.answer1,
                ),
                20.kh,
                _buildStyledText(controller.questions[1]),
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

  Widget _buildStyledText(String text) {
    List<String> boldWords = [
      "Keep Doing",
      "Ease Up",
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
