import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s11/t1m3s11_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m3s11 extends StatelessWidget {
  T1m3s11({super.key});

  final T1m3s11Controller controller = Get.put(T1m3s11Controller());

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
            onTap: () async{
              if (controller.userId != null &&
                  controller.activityDocRef != null) {
                await controller.screenTimeService.logScreenExit(
                  activityDocRef: controller.activityDocRef!,
                  singleQuestion: controller.screenQuestion,
                  singleAnswer: controller.answer1.text,
                );
                Get.toNamed(Routes.t1M3S12);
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
                CommonTextField(
                    controller: controller.answer1,
                    hintText:
                        "\"I have a big presentation coming up, and while some of my teammates haven't been as helpful in the past, it's not entirely on me. I can talk to them about what I need, delegate tasks, and work together to make it happen. Even if it doesn’t go perfectly, I’ve handled tough situations before, and people will understand that I did my best. I’m not alone in this, and I can learn from whatever happens.\""),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
