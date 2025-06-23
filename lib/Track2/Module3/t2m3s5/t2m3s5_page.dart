import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s5/t2m3s5_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

import '../../../firebase/firebase_utils.dart';

class T2m3s5 extends StatelessWidget {
  T2m3s5({super.key});

  final T2m3s5Controller controller = Get.put(T2m3s5Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Values",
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
              Map<int, String> questionMap = {};
              Map<int, String> answerMap = {};

              List<Map<String, String?>> allAnswers = [
                controller.answer1,
                controller.answer2,
                controller.answer3,
              ];

              int index = 1;
              for (var answer in allAnswers) {
                if (answer.isNotEmpty) {
                  questionMap[index] = answer['question'] ?? '';
                  answerMap[index] = answer['answer'] ?? '';
                  index++;
                }
              }
              await controller.screenTimeService.logScreenExit(
                activityDocRef: controller.activityDocRef!,
                questions: questionMap,
                answers: answerMap,
                singleQuestion: controller.screenQuestion,
                singleAnswer: controller.selectedCategories,
              );
              await saveSelectionsT2M3S5(
                "SelectionsT2M3S5",
                questions: questionMap,
                answers: answerMap,
                singleQuestion: controller.screenQuestion,
                singleAnswer: controller.selectedCategories,
              );
              Get.toNamed(Routes.t2M3S6);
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
              ContentProvider(content: controller.screenQuestion),
              10.kh,
              ...List.generate(controller.categories.length, (index) {
                print("category example : ${controller.categories[index]}");
                return Padding(
                  padding: const EdgeInsets.only(bottom: 5),
                  child: Obx(
                    () => CommonButton(
                      btnText: controller.categories[index],
                      backgroundColor: controller.isActiveList[index].value
                          ? mainButtonColor
                          : Colors.grey[400],
                      onTap: () {
                        controller.toggleSelection(index);
                      },
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
