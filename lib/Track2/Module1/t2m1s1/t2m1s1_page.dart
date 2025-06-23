import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s1/t2m1s1_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m1s1 extends StatelessWidget {
  T2m1s1({super.key});

  final T2m1s1Controller controller = Get.put(T2m1s1Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "What are Vicious Cycles?",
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
              Get.toNamed(Routes.t2M1S2);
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
            Obx(
              () => ContentProvider(
                  content:
                      "Welcome to the first module of this track, ${controller.userName.value.capitalizeFirst}! Let's get one thing out of the way-these feelings of negativity and depression really suck. It drains your energy, steals your joy, and turns even simple tasks into impossible mountains to climb. It’s like being stuck in a loop where one negative thought fuels another, trapping you in a cycle of despair."),
            ),
            10.kh,
            const ContentProvider(
              content:
                  "We are not looking to say \"everything will be alright!\". Things take time to get better- but it definitely gets better with practice ( yes, which is another hard thing to do, but it has good results, we promise.)",
            )
          ],
        ),
      ),
    );
  }
}
