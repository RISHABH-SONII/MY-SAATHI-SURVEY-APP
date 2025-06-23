import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module4/t1m4s9/t1m4s9_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/appTheme/appTextTheme.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m4s9 extends StatelessWidget {
  T1m4s9({super.key});

  final T1m4s9Controller controller = Get.put(T1m4s9Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Overcoming Avoidance",
          isArrowBack: true,
          actionIconName: Icons.home,
          actionOnTap: () {
            Get.offAllNamed(Routes.dashBoardScreen);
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
                Get.toNamed(Routes.t1M4S10);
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
                    controller: controller.answer1,
                    hintText:
                        '" i could probably just send her a message and asking her for a chat with no pressure."'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStyledText(String text) {
    List<String> boldWords = [
      "slightly",
      "closer",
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
