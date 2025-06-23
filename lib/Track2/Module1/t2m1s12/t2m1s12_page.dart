import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s12/t2m1s12_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m1s12 extends StatelessWidget {
  T2m1s12({super.key});

  final T2m1s12Controller controller = Get.put(T2m1s12Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: CustomAppBar2(
          titleText: "Take a Moment to Reflect..",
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
                await controller.screenTimeService
                    .logScreenExit(activityDocRef: controller.activityDocRef!);
                Get.offAllNamed(Routes.track2Detail);
              }
              else{
                showSnackbar("Failed", "Something went wrong");
              }
            },
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                content:
                    "Doing this hard part is what reduces negative moods. If we wait for motivation or positive feelings to take action, we may never move forward. But by taking even the smallest step—whether it's starting a task, talking to someone, or practicing relaxation techniques—we can begin to feel more motivated, less depressed, or more confident.",
              ),
              10.kh,
              const ContentProvider(
                content:
                    "Even though it doesn't make too much sense when you're feeling the way you are feeling, eventually it does start working. In the next session we will start looking at this process even more closely. See you!",
              )
            ],
          ),
        ),
      ),
    );
  }
}
