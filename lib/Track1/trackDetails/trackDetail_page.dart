import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track1/trackDetails/trackDetail_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class TrackDetail extends StatelessWidget {
  TrackDetail({super.key});
  final TrackDetailController controller = Get.put(TrackDetailController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Managing Worry",
        isArrowBack: true,
        isMenuIcon: false,
        onTap: () {
          Get.offAllNamed(Routes.dashBoardScreen,arguments: "");
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Obx(
            () => ContentProvider(
                  content: "Hi, ${controller.userName.value.capitalizeFirst}! It's good to see you.",
                ),
              ),
            ),
            10.kh,
            const ContentProvider(
              content:
              "You might have chosen this path based on a suggestion from the survey or just because it is something you want to work on. Either way, it’s great you have taken a step towards to manage it better! The challenges and pressures you face during college life can cause a lot of stress and anxiety, and the sessions that follow are designed to teach you skills and techniques to help you cope with stressful situations and manage your worries. Take a look, start with something that seems like it would help. Our recommendations are to start with the first module and do it serially, but it's upto you.",
            ),
            16.kh,
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(), // Smooth scrolling
                children: [
                  CommonButton(
                    fontSize: 13,
                    btnText: "MODULE 1 : Thought Traps",
                    onTap: () => Get.toNamed(Routes.t1M1S1),
                  ),
                  CommonButton(
                    fontSize: 13,
                    btnText: "MODULE 2: Muscle Relaxation",
                    onTap: () => Get.toNamed(Routes.t1M2S1),
                  ),
                  CommonButton(
                    fontSize: 13,
                    btnText: "MODULE 3: Challenging and Reshaping Thoughts",
                    onTap: () => Get.toNamed(Routes.t1M3S1),
                  ),
                  CommonButton(
                    fontSize: 13,
                    btnText: "MODULE 4: Overcoming Avoidance",
                    onTap: () => Get.toNamed(Routes.t1M4S1),
                  ),
                  CommonButton(
                    fontSize: 13,
                    btnText: "MODULE 5: Self Compassion and Maintenance",
                    onTap: () => Get.toNamed(Routes.t1M5S1),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
