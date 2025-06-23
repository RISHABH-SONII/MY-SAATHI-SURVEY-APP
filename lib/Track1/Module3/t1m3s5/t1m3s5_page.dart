import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s5/t1m3s5_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m3s5 extends StatelessWidget {
  T1m3s5({super.key});

  final T1m3s5Controller controller = Get.put(T1m3s5Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Reshaping Negative Thoughts",
          isArrowBack: true,
          actionIconName: Icons.home,
          actionOnTap: () {
            Get.offAllNamed(Routes.dashBoardScreen);
          },
          actionIconName2: Icons.help,
          actionOnTap2: () {
            MyFunctions.openWhatsApp(
              phoneNumber: "919674308981", // Use country code + number (no '+' sign)
              message: "Hi, I'm facing an issue with the app. Could you please help me resolve it?",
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
                Get.toNamed(Routes.t1M3S6);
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
                        'Now, Let\'s work on a building a thought record which can help reduce distress. We will do this through a series of questions.'),
                10.kh,
                const ContentProvider(
                  content: "(You may skip some questions going forward if it’s not seeming relevant to you. But it’s important to atleast answer 3-4 of them!)",
                ),
                20.kh,
                ContentProvider(
                  content: controller.questions[0],
                ),
                10.kh,
                CommonTextField(
                    controller: controller.answer1,
                    hintText:
                        '"I just feel so stressed and frustrated. It makes me feel like I’m doing everything myself and that I’m not getting any help. I also start thinking I’m gonna fail and that people will see me as a failure, which just makes everything feel worse."'),
                20.kh,
                ContentProvider(
                  content: controller.questions[1],
                ),
                10.kh,
                CommonTextField(
                    controller: controller.answer2,
                    hintText:
                        '"If I didn’t believe this, I’d probably feel a lot more relaxed. I’d trust that I don’t have to do everything on my own and that we can work together as a team. I wouldn’t feel as anxious, and I could actually focus on getting things done instead of panicking."'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
