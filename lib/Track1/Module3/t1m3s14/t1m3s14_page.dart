import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module3/t1m3s14/t1m3s14_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m3s14 extends StatelessWidget {
  T1m3s14({super.key});

  final T1m3s14Controller controller = Get.put(T1m3s14Controller());


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar2(
          titleText: "Set Goals",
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
                await controller.screenTimeService
                    .logScreenExit(activityDocRef: controller.activityDocRef!);
                Get.offAllNamed(Routes.trackDetail);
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
            children: [
              const ContentProvider(
                content:
                    "Before we end, we would recommend you to set a goal once a week to think about if there's something you are avoiding, and overcome it using this module.",
              ),
              5.kh,
              CommonButton(btnText: "Set Goals",onTap: () {
                Get.offAllNamed(Routes.dashBoardScreen,arguments: 3);
              },),
            ],
          ),
        )
        );
  }
}
