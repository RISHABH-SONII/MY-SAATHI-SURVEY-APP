import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/Track3/Module5/t3m5s7/t3m5s7_controller.dart';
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

class T3m5s7 extends StatelessWidget {
  T3m5s7({super.key});

  final T3m5s7Controller controller = Get.put(T3m5s7Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Emotional Acceptance",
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
                // List<String> collectedAnswers = [
                //   controller.answer1.text,
                //   controller.answer2.text,
                // ];
                // Map<int, String> questionMap = {};
                // Map<int, String> answerMap = {};
                //
                // for (int i = 0; i < controller.questions.length; i++) {
                //   questionMap[i + 1] = controller.questions[i];
                //   answerMap[i + 1] =
                //       i < collectedAnswers.length ? collectedAnswers[i] : "";
                // }
                await controller.screenTimeService.logScreenExit(
                  activityDocRef: controller.activityDocRef!,
                  // questions: questionMap,
                  // answers: answerMap,
                );
                Get.toNamed(Routes.t3M5S8);
              }
              else{
                showSnackbar("Failed", "Something went wrong");
              }
            },
          ),
        ),
        body: const SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ContentProvider(
                  isRichText: true,
                  richTextSegments: [
                    {"You, observer, are ":false},
                    {"the constant. ":true},
                    {"Emotions can come, flow through you, evolve, or fade. Either suppressing it inside or reacting to it in an exaggerated manner doesn’t help with this process. However, we get that detaching yourself in this manner is not always easy to do when things are going wrong in your life. In those moments, we have to remember we have agency over this gap between emotions and our reactions. We can remember to be kind to ourselves and try. Let’s do that with some self compassion.":false},
                  ],
                ),
                // 10.kh,
                // const ContentProvider(
                //   content: "Choose a particular difficult actor, who is getting in the way of the way you want the play to be- on stage.",
                // ),
                // 10.kh,
                // const ContentProvider(
                //   isRichText: true,
                //   richTextSegments: [
                //     {"Try to think: ":false},
                //     {"Can I influence how this actor is impacting me in any way?":true},
                //   ],
                // ),
                // 10.kh,
                // const ContentProvider(
                //   content: "Imagine the actor is on stage because of something within your sphere of control— you are the director of the play. For example, a difficult conversation you’ve been postponing, or a practical step you could take to resolve or improve an issue. What would it be in your case?",
                // ),
                // 10.kh,
                // CommonTextField(
                //   hintText:
                //       "\"I realize that the jittery actor might be fueled by my anxiety over an upcoming final exam I've been procastinating for.\"",
                //   controller: controller.answer1,
                // ),
                // 10.kh,
                // const ContentProvider(
                //   isRichText: true,
                //   richTextSegments: [
                //     {"You, observer are ":false},
                //     {"the constant. ":true},
                //     {"Actors can come and go on the stage. Detaching yourself is not always easy to do when things are going wrong in your life- still, we have to remember we have agency over this gap where we make decision to react..ultimately, conscious positive decisions end up making things better.\n\nChoose a particular difficult actor, who is getting in the way of the way you want the play to be- on stage.\n\nTry to think: Can I influence how this actor is impacting me in any way?\n\nImagine the actor is on stage because of something within your sphere of control— you are the director of the play. For example, a difficult conversation you’ve been postponing, or a practical step you could take to resolve or improve an issue. What would it be in your case? ":false},
                //   ],
                // ),
                // 10.kh,
                // CommonTextField(
                //   hintText:
                //       "\"If it's something i can't control, I'll set clear boundaries, practice self-care, and remind myself that I can only change how I feel about it, not the situation itself.\"",
                //   controller: controller.answer2,
                // ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
