import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s9/soothing_activities/soothing_activities_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class SoothingActivities extends StatelessWidget {
  SoothingActivities({super.key});

  final SoothingActivitiesController controller =
      Get.put(SoothingActivitiesController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: controller.fetchedValue,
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
          btnText: "Continue",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.back();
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
            ContentProvider(
                isBold: true,
                letterSpacing: 0,
                content: controller
                        .mainDescription[controller.fetchedValue]?.header ??
                    ""),
            10.kh,
            ContentProvider(
                content: controller.mainDescription[controller.fetchedValue]
                        ?.description ??
                    ""),
            10.kh,
            _listBuilder(),
          ],
        ),
      ),
    );
  }

  Widget _listBuilder() {
    List<Map<String, String>> points =
        controller.listPoints[controller.fetchedValue] ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: points.map((entry) {
        String boldText = entry["bold"] ?? "";
        String lightText = entry["light"] ?? "";
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 9.0),
                child: Icon(Icons.circle, size: 8, color: Colors.black),
              ), // Bullet point
              const SizedBox(width: 8), // Space between icon and text
              Expanded(
                child: RichText(
                  textAlign: TextAlign.start,
                  text: TextSpan(
                    style: const TextStyle(
                        fontSize: 15,
                        color: Colors.black,
                        height: 1.5,
                        letterSpacing: 0),
                    children: [
                      TextSpan(
                        text: boldText,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      const WidgetSpan(child: SizedBox(width: 8)),
                      TextSpan(
                        text: lightText,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.normal),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
