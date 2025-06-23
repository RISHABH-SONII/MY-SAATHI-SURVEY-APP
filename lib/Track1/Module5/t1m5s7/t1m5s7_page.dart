import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s7/t1m5s7_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T1m5s7 extends StatelessWidget {
  T1m5s7({super.key});

  final T1m5s7Controller controller = Get.put(T1m5s7Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Working With Inner Critic",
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
              Get.toNamed(Routes.t1M5S8);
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
                    'When you imagine such statements being said as ‘you’ statements, they are infused with less certainty and power and are easier to challenge and question. Instead of trying to banish them forcefully, you simply say to this part of yourself :'),
            10.kh,
            const ContentProvider(
              isBold: true,
              content:
                  '"Oh that\'s just [Critic\'s name] worrying about me again. Hey, I hear you. Thank you for your views, but I will do what I have to do."',
            ),
            10.kh,
            const ContentProvider(
              content:
                  'Remember, this doesn\'t mean toxic positivity- realistic thinking is encouraged. It only means that instead of feeling like "I am doomed" you can feel more in line of " I have done some things right and I will learn more, how can i move forward?',
            )
          ],
        ),
      ),
    );
  }
}
