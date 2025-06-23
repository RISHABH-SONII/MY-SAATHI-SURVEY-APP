
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/track2Details/track2Details_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class Track2Detail extends StatelessWidget {
  Track2Detail({super.key});
  final Track2DetailController controller = Get.put(Track2DetailController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Overcoming negativity",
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
                  content:
                  "Hi there, ${controller.userName.value.capitalizeFirst}! We are glad that you have taken the first step towards learning skills to improve your mental health. You might have chosen this track based on a suggestion from the survey or just because it is something you want to work on. Either way, we’re glad you’re here!",
                ),
              ),
              10.kh,
              const ContentProvider(
                content: "The challenges and pressures you face during college life coupled with family and relationship issues sometimes get very overwhelming. They affect our moods and the way we think and feel about ourselves. When things get too stressful and out of control, many people report feeling helpless, sad and lonely. If you have been feeling the same way, this program is here to help. The sessions that follow are designed to teach you skills and techniques to help you cope with these negative things and help you deal with life more positively.",
              ),
              10.kh,
              const ContentProvider(
                content: "Take a look, start with something that seems like it would help. our recommendations are to start with the first module and do it serially, but it's upto you.",
              ),
              10.kh,
              CommonButton(
                fontSize: 13,
                btnText: "MODULE 1: Identifying cycles of negativity",
                onTap: () => Get.toNamed(Routes.t2M1S1),
              ),
              CommonButton(
                fontSize: 13,
                btnText: "MODULE 2: Activity Monitoring",
                onTap: () => Get.toNamed(Routes.t2M2S1),
              ),
              CommonButton(
                fontSize: 13,
                btnText: "MODULE 3: Values, Pleasure and Mastery ",
                onTap: () => Get.toNamed(Routes.t2M3S1),
              ),
              CommonButton(
                fontSize: 13,
                btnText: "MODULE 4: Enjoyment Experiments",
                onTap: () => Get.toNamed(Routes.t2M4S1),
              ),
              CommonButton(
                fontSize: 13,
                btnText: "MODULE 5: Maintaining Success",
                onTap: () => Get.toNamed(Routes.t2M5S1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
