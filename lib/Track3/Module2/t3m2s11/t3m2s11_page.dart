import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s11/t3m2s11_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T3m2s11 extends StatelessWidget {
  T3m2s11({super.key});

  final T3m2s11Controller controller = Get.put(T3m2s11Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "All done!",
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
              Get.offAllNamed(Routes.track3Detail);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ContentProvider(
                content:
                    "Awesome work—understanding your Window of Tolerance and knowing where you are at is a huge progress. Keep the small actions we have talked about today in mind, and whenever you find yourself out of balance, you’ll know exactly which route to follow."),
          ],
        ),
      ),
    );
  }
}
