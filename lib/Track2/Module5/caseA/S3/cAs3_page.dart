import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S3/cAs3_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class CaS3Page extends StatelessWidget {
  CaS3Page({super.key});

  final CaS3Controller controller = Get.put(CaS3Controller());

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
              Get.toNamed(Routes.caseaScreen4);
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
                  "Having these thoughts, feelings and behaviors are a natural response when the situation is distressing for you. It's also a warning that you are not being able to accept something. The loop often goes : distressing situation- negative feeling and thoughts- getting even more distressed about the fact that you are having these feelings and thoughts.",
            ),
            10.kh,
            const ContentProvider(
              content:
                  "We tend to put a lot of weight on what we \"should\" or \"supposed\" to be feeling or doing. We tend to forget a part of being human is just feeling pain and discomfort at times. However, that doesn't mean we have to keep on suffering when we can try moving on from the pain.",
            )
          ],
        ),
      ),
    );
  }
}
