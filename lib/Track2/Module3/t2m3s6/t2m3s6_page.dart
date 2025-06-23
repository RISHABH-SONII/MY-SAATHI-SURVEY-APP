import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s6/t2m3s6_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m3s6 extends StatelessWidget {
  T2m3s6({super.key});

  final T2m3s6Controller controller = Get.put(T2m3s6Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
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
                await controller.screenTimeService.logScreenExit(
                  activityDocRef: controller.activityDocRef!,
                  singleQuestion: controller.screenQuestion,
                  singleAnswer: controller.answer1.text,
                );
                Get.toNamed(Routes.t2M3S7);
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
                  content: controller.screenQuestion,
                ),
                10.kh,
                CommonTextField(
                  hintText:
                      "\"I want to grow older in a way where i won't need others' help to do basic things. i want to start by atleast taking a walk everyday. i don't have comfy shoes for that- i should buy that first. My goal is to get atleast 10-15 mins of walking in.\"",
                  controller: controller.answer1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
