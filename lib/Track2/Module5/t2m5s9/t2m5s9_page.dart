import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/t2m5s9/t2m5s9_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m5s9 extends StatelessWidget {
  T2m5s9({super.key});

  final T2m5s9Controller controller = Get.put(T2m5s9Controller());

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
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t2M5S10, arguments: "");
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
                {
                  "Kudos on everything you’ve done so far—seriously, that’s something to be proud of. ":
                      true
                },
                {
                  "If you're looking to build even stronger problem-solving skills, build mindfulness, or want support with worries and overwhelming emotions, check out the dedicated tracks and worksheets available in the app. They’re here to help you feel more in control and supported, every step of the way.":
                      false
                },
              ],
            ),
            10.kh,
            CommonButton(
              btnText: "Managing Worry",
              onTap: () {
                Get.toNamed(Routes.trackDetail);
              },
            ),
            CommonButton(
              btnText: "Mastering Emotions",
              onTap: () {
                Get.toNamed(Routes.track3Detail);
              },
            ),
            CommonButton(
              btnText: "Interactive worksheets",
              onTap: () {
                Get.toNamed(Routes.informativeWorksheets);
              },
            ),
            CommonButton(
              btnText: "Mindfulness Practices",
              onTap: () {
                Get.toNamed(Routes.videoPlaylist,
                    arguments: {"playListName": "Mindfulness Practices"});
              },
            ),
          ],
        ),
      ),
    );
  }
}
