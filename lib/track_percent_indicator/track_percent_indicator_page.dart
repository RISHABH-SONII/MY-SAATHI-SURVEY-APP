import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/track_percent_indicator/track_percent_indicator_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class TrackPercentIndicatorPage extends StatelessWidget {
  TrackPercentIndicatorPage({super.key});
  final TrackPercentIndicatorController controller = Get.put(TrackPercentIndicatorController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar2(titleText: "Track Indicator",isArrowBack: false,isMenuIcon: false,),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 15),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              child: Column(
                children: [
                  const ContentProvider(
                    content: "From your answers, it seems that you may benefit from some options specialized to you.\nWould you want to choose of these tracks right now or do it later?",
                  ),
                  20.kh,
                  Obx(() {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: controller.trackPages.asMap().entries.map((page) {
                        final index = page.key;
                        final pageName = page.value;
                        return GestureDetector(
                          onTap: () {
                            if (index == 0) {
                              Get.offNamed(Routes.trackDetail);
                            } else if (index == 1) {
                              Get.offNamed(Routes.track2Detail);
                            } else {
                              Get.offNamed(Routes.track3Detail);
                            }
                          },
                          child: Container(
                            alignment: Alignment.center,
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: boxShadowColor, width: 1),
                            ),
                            child: ContentProvider(
                              content: pageName,
                            ),
                          ),
                        );
                      }).toList(),
                    );
                  }),
                ],
              ),
            ),
            SizedBox(
              child: Column(
                children: [
                  CommonButton(btnText: "Skip",onTap: () {
                    Get.offNamed(Routes.dashBoardScreen);
                  },),
                  CommonButton(btnText: "Proceed",onTap: () {
                    Get.offNamed(Routes.trackDetail);
                  },),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}