import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s4/t2m3s4_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T2m3s4 extends StatelessWidget {
  T2m3s4({super.key});

  final T2m3s4Controller controller = Get.put(T2m3s4Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Values",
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
              Get.toNamed(Routes.t2M3S5);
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
              isRichText: true,
              richTextSegments: [
                {"Feelings ": true},
                {"or ": false},
                {"internal states ": true},
                {
                  "are temporary emotional states (e.g., feeling happy or upset in a given moment). ":
                      false
                },
                {"How people treat us ": true},
                {
                  "refers to external factors or actions from others (e.g., being treated kindly or unfairly). ":
                      false
                },
                {"Goals ": true},
                {
                  "might be some things that are concrete achievement to be had. None of these are exactly values. ":
                      false
                },
                {"Values ": true},
                {
                  "are abstract concepts that guide your long-term decisions and actions- that give your life meaning. This can be family, health, personal growth, spirituality.":
                      false
                }
              ],
            ),
          ],
        ),
      ),
    );
  }
}
