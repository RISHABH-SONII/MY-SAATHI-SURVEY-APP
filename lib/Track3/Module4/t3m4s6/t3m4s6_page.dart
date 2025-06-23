import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module4/t3m4s6/t3m4s6_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m4s6 extends StatelessWidget {
  T3m4s6({super.key});

  final T3m4s6Controller controller = Get.put(T3m4s6Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Willing to feel Your Emotions",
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
            // Obx(() => ContentProvider(
            //     content: controller.countdown.value > 0
            //         ? "Button will enabled in ${controller.countdown.value} seconds"
            //         : "You can proceed now!")),
            // 5.kh,
            Obx(
              () => CommonButton(
                btnText: "Let's move on",
                onTap: controller.isEnabled.value
                    ? () async {
                        if (controller.userId != null &&
                            controller.activityDocRef != null) {
                          await controller.screenTimeService.logScreenExit(
                              activityDocRef: controller.activityDocRef!);
                          Get.toNamed(Routes.t3M4S7);
                        }
                        else{
                          showSnackbar("Failed", "Something went wrong");
                        }
                      }
                    : null,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {"These emotions may feel like a ": false},
                  {"heavy brick held out at arm’s length ": true},
                  {
                    "—hard to bear because it feels heavier so far away from us. ":
                        false
                  },
                  {"Imagine instead bringing that brick close to you.": true},
                ],
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {"Notice if your body feels any different ": false},
                  {
                    "when you ‘allow’ the emotion in rather than pushing it away, ":
                        true
                  },
                  {"avoiding it, trying not to think about it. ": false},
                ],
              ),
              10.kh,
              const ContentProvider(
                  content:
                      "You can do a simple self-check by placing your hand on an area where you feel discomfort. Take a few deep breaths and as much time as you need to feel to be able to allow the emotions inside you."),
              10.kh,
              Image.asset("assets/gif/timer_r.gif"),
            ],
          ),
        ),
      ),
    );
  }
}
