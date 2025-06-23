import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/track3Details/track3Details_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class Track3Detail extends StatelessWidget {
  Track3Detail({super.key});
  final Track3DetailController controller = Get.put(Track3DetailController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Mastering Emotions",
        isArrowBack: true,
        onTap: () {
          Get.offAllNamed(Routes.dashBoardScreen,arguments: "");
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Obx(
              () => ContentProvider(
                  content: "Hi there, ${controller.userName.value.capitalizeFirst}! We are glad that you have taken the first step towards learning skills to improve your mental health. You might have chosen this track based on a suggestion from the survey or just because it is something you want to work on. Either way, we’re glad you’re here! Take control of your emotional world and build the resilience you need to navigate life’s ups and downs.",
                ),
              ),
              10.kh,
              const ContentProvider(
                content: "In this track, you'll learn to Identify subtle shifts and patterns in your feelings, discover techniques to manage stress and transform overwhelming emotions and learn how to maintain balance, even during challenging times. Through interactive exercises, guided reflections, and self-monitoring tools, you’ll unlock your potential to handle emotional challenges with confidence and grace.",
              ),
              10.kh,
              const ContentProvider(
                fontWeight: FontWeight.normal,
                isBold: true,
                content: "Ready to master your emotions? Let’s get started.",
              ),
              10.kh,
              CommonButton(
                fontSize: 13,
                btnText: "Module 1 - To know your feelings ",
                onTap: () => Get.toNamed(Routes.t3M1S1),
              ),
              CommonButton(
                fontSize: 13,
                btnText: "Module 2 - Window of tolerance",
                onTap: () => Get.toNamed(Routes.t3M2S1),
              ),
              CommonButton(
                fontSize: 13,
                btnText: "Module 3 - Learning How to RESISTT   ",
                onTap: () => Get.toNamed(Routes.t3M3S1),
              ),
              CommonButton(
                fontSize: 13,
                btnText: "Module 4 - To sit with your emotions  ",
                onTap: () => Get.toNamed(Routes.t3M4S1),
              ),
              CommonButton(
                fontSize: 13,
                btnText: "Module 5 - Acceptance of your emotions ",
                onTap: () => Get.toNamed(Routes.t3M5S1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
