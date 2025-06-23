import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module2/t2m2s6/t2m2s6_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m2s6 extends StatelessWidget {
  T2m2s6({super.key});

  final T2m2s6Controller controller = Get.put(T2m2s6Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "All Done!",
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
              Get.toNamed(Routes.t2M2S7);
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
                {"Okay! ": false},
                {
                  "You will notice that some activities that are making you down has some components that are necessary to do in life, even if you really don't like it. ":
                      true
                },
                {
                  "Like, doing laundry or washing dishes, or sitting through a boring class cause the material will indeed help your grade.":
                      false
                },
              ],
            ),
            10.kh,
            const ContentProvider(
              isRichText: true,
              richTextSegments: [
                {"For now, just become ": false},
                {"aware ": true},
                {
                  "about what are the things that are impacting your mood and ":
                      false
                },
                {
                  "try to do more UP activities, even if you can't reduce certain \"DOWN\" activities. ":
                      true
                },
                {
                  "Awareness is the first step to make long-lasting change! We will learn how to tackle the other things in the next module.":
                      false
                },
              ],
            ),
          ],
        ),
      ),
    );
  }
}
