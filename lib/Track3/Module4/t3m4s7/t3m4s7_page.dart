import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s7/t3m4s7_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/appTheme/appTextTheme.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m4s7 extends StatelessWidget {
  T3m4s7({super.key});

  final T3m4s7Controller controller = Get.put(T3m4s7Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Willing to feel Your Emotions",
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
                await controller.screenTimeService.logScreenExit(
                  activityDocRef: controller.activityDocRef!,
                  singleQuestion: controller.screenQuestion,
                  singleAnswer: controller.answer1.text,
                );
                Get.toNamed(Routes.t3M4S8);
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
                _buildStyledText(controller.screenQuestion),
                10.kh,
                CommonTextField(
                  hintText:
                      "\"I'm feeling a tight spot in my chest and a little flutter in my stomach. i think my anxiety is here to tell me something that i'm not doing right.\"",
                  controller: controller.answer1,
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
      "*Note: This isn't about the why the emotion is there- overanalyzing our emotions is another form of avoiding feeling it.",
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
