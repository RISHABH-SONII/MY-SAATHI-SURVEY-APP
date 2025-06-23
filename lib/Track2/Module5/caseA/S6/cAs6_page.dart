import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S6/cAs6_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class CaS6Page extends StatelessWidget {
  CaS6Page({super.key});

  final CaS6Controller controller = Get.put(CaS6Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Maintaining Success",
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
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CommonButton(btnText: "Check out the Mastering Emotions track ",onTap: () {
              Get.offAllNamed(Routes.track3Detail);
            },),
            CommonButton(
              btnText: "Next",
              onTap: () async {
                if (controller.userId != null &&
                    controller.activityDocRef != null) {
                  await controller.screenTimeService
                      .logScreenExit(activityDocRef: controller.activityDocRef!);
                  Get.toNamed(Routes.t2M5S6);
                }
                else{
                  showSnackbar("Failed", "Something went wrong");
                }
              },
            ),
          ],
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ContentProvider(
              content:
                  "Alright! Try practicing this skill whenever you notice that you are not able to accept something. it is okay to not be able to do it immediately, it can be a hard skill to develop. Module 4 and 5 of mastering emotions track can help you with this. ",
            ),
          ],
        ),
      ),
    );
  }
}
