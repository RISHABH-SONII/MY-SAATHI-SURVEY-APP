import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/Module5/t1m5s9/t1m5s9_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T1m5s9 extends StatelessWidget {
  T1m5s9({super.key});

  final T1m5s9Controller controller = Get.put(T1m5s9Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Maintaining Progress",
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
              Get.toNamed(Routes.t1M5S10);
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
                    'When we are dealing with low motivation and inaction because of our anxious thoughts and feelings, good habits are what keeps us afloat. These are automatic scripts like brushing your teeth- you don\'t think twice before doing them. In return, these actions help in reducing the mental hardships. Eventually with consistent practice, dealing with anxiety gets easier and easier. On the flipside, bad habits can drag us down make anxiety worse.'),
          ],
        ),
      ),
    );
  }
}
