import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/dashboard_module/pages/home_module/home_page_controller.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final HomePageController controller = Get.put(HomePageController());

  final List<Map<String, dynamic>> trackOptions = [
    {
      "label": "Track 1\nManaging Worry",
      "icon": "assets/images/managingWorry.png",
      "onTap": () => Get.toNamed(Routes.trackDetail),
    },
    {
      "label": "Track 2\nOvercoming Negativity",
      "icon": "assets/images/overComingNegativity.png",
      "onTap": () => Get.toNamed(Routes.track2Detail),
    },
    {
      "label": "Track 3\nMastering Emotions",
      "icon": "assets/images/mastering_emotions.png",
      "onTap": () => Get.toNamed(Routes.track3Detail),
    },
  ];
  final List<Map<String, dynamic>> toolOptions = [
    {
      "label": "Tools\nto Unwind",
      "icon": "assets/images/tools_to_unwind.png",
      "onTap": () => Get.toNamed(Routes.videoPlaylist,
          arguments: {"playListName": "Tools to unwind"}),
    },
    {
      "label": "Mindfulness\nPractices",
      "icon": "assets/images/mindfulness_practices.png",
      "onTap": () => Get.toNamed(Routes.videoPlaylist,
          arguments: {"playListName": "Mindfulness Practices"}),
    },
  ];
  final List<Map<String, dynamic>> worksheetOptions = [
    {
      "label": "Anger Management",
      "icon": "assets/images/anger_management.png",
      "onTap": () => Get.toNamed(Routes.angerManagement),
    },
    {
      "label": "Building Healthy Habits",
      "icon": "assets/images/building_healthy_habits.png",
      "onTap": () => Get.toNamed(Routes.buildingHealthyHabits),
    },
    {
      "label": "Building Resilience",
      "icon": "assets/images/building_resilience.png",
      "onTap": () => Get.toNamed(Routes.buildingResilience),
    },
    {
      "label": "Reducing Critical Shame",
      "icon": "assets/images/reducing_critical_shame.png",
      "onTap": () => Get.toNamed(Routes.reducingCriticalShameAndGuilt),
    },
    {
      "label": "Building Social Support",
      "icon": "assets/images/building_social_support.png",
      "onTap": () => Get.toNamed(Routes.buildingSocialSupport),
    },
    {
      "label": "Self Affirmation",
      "icon": "assets/images/self_affirmation.png",
      "onTap": () => Get.toNamed(Routes.selfAffirmation),
    },
    {
      "label": "Short-term Goals",
      "icon": "assets/images/short_term_goals.png",
      "onTap": () => Get.toNamed(Routes.shortTermGoals),
    },
    {
      "label": "Addressing Avoidance",
      "icon": "assets/images/addressing_avoidance.png",
      "onTap": () => Get.toNamed(Routes.addressingAvoidance),
    },
    {
      "label": "Being Assertive",
      "icon": "assets/images/being_assertive.png",
      "onTap": () => Get.toNamed(Routes.beingAssertive),
    },
    {
      "label": "Time management",
      "icon": "assets/images/time_management.png",
      "onTap": () => Get.toNamed(Routes.timeManagement),
    },
    {
      "label": "Planning for the Future",
      "icon": "assets/images/planning_for_the_future.png",
      "onTap": () => Get.toNamed(Routes.planningForTheFuture),
    },
    {
      "label": "Stress Management",
      "icon": "assets/images/stress_management.png",
      "onTap": () => Get.toNamed(Routes.stressManagement),
    },
    {
      "label": "Worry Time",
      "icon": "assets/images/worry_time.png",
      "onTap": () => Get.toNamed(Routes.worryTime),
    },
    {
      "label": "Battling Procastination",
      "icon": "assets/images/battling_procastination_icon.png",
      "onTap": () => Get.toNamed(Routes.battlingProcastination),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
          padding: const EdgeInsets.only(left: 16.0,right: 16.0,bottom: 16.0),
          child: ListView(
            children: [
              _buildSectionTile("Growth Paths"),
              _buildGrid(trackOptions),
              10.kh,
              _buildSectionTile("Calm Corner"),
              _buildGrid(toolOptions),
              10.kh,
              _buildSectionTile("Self-Discovery Zone"),
              _buildGrid(worksheetOptions),
            ],
          )),
    );
  }

  Widget _buildSectionTile(String providedSectionName) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: ContentProvider(
        isBold: true,
        fontSize: 18,
        content: providedSectionName,
      ),
    );
  }

  Widget _buildGrid(List providedList) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: providedList.length,
      padding: EdgeInsets.zero,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.750,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final option = providedList[index];
        return GestureDetector(
          onTap: option['onTap'],
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: boxShadowColor),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Image.asset(
                      option['icon'],
                      width: double.infinity,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8.0, vertical: 4.0),
                  child: CommonButton(
                    fontSize: 10,
                    // padding:  const EdgeInsets.symmetric(horizontal: 2.5, vertical: 3.5),
                    btnText: option['label'],
                    onTap: option['onTap'],
                  ),
                ),
                3.5.kh,
              ],
            ),
          ),
        );
      },
    );
  }
}
