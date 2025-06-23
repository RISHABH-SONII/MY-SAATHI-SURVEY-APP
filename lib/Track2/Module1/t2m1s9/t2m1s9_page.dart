import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s9/t2m1s9_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m1s9 extends StatelessWidget {
  T2m1s9({super.key});

  final T2m1s9Controller controller = Get.put(T2m1s9Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: CustomAppBar2(
          titleText: "Identifying Vicious Cycles",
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
                Get.toNamed(Routes.t2M1S10);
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
                isRichText: true,
                richTextSegments: [
                  {"This ": false},
                  {"second vicious cycle ": true},
                  {
                    "shows how the outcomes of the first cycle lead to more problems, which loop back to worsen your mood. Now you see two interlinked cycles feeding each other.":
                        false
                  },
                ],
              ),
              10.kh,
              Image.asset("assets/images/t2M1S9_image.png"),
            ],
          ),
        ));
  }
}
