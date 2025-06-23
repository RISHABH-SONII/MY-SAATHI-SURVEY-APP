import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/dashboard_module/pages/mood_tracker/moodTrackerPage/moodTracker_controller.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class MoodTrackerPage extends StatelessWidget {
  MoodTrackerPage({super.key});

  final MoodTrackerController controller = Get.put(MoodTrackerController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Obx(() {
            final hasTodayMoods = controller.todayMoods.isEmpty;
            final hasMoodHistory = controller.moodDataList.isNotEmpty;
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (hasTodayMoods)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const ContentProvider(
                            content: "Select Today's Mood",
                            color: contentTextColor,
                            align: TextAlign.center,
                            isBold: true,
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                          ),
                          10.kh,
                          _buildMoodSelection(),
                        ],
                      ),
                    //5.kh,
                    const ContentProvider(
                      content: "Your Recent Mood History",
                      color: contentTextColor,
                      align: TextAlign.center,
                      isBold: true,
                      fontWeight: FontWeight.w500,
                      fontSize: 17,
                    ),
                    10.kh,
                    if (hasMoodHistory)
                      _moodList()
                    else
                      Center(
                        child: Container(
                          padding: const EdgeInsets.only(
                              top: 100, left: 50, right: 50, bottom: 0),
                          child: ContentProvider(
                            content:
                                "No mood entries yet. Start by selecting your mood above!",
                            fontSize: 13,
                            fontWeight: FontWeight.w400,
                            isBold: true,
                            color: Colors.grey.shade600,
                            align: TextAlign.center,
                          ),
                        ),
                      ),
                  ]),
            );
          }),
        ),
      ),
    );
  }

  Widget _moodList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: controller.moodDataList.length,
      itemBuilder: (context, index) {
        var moodEntry = controller.moodDataList[index];
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
          padding: const EdgeInsets.all(10.0),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(10)),
              color: scaffoldColor,
              boxShadow: [BoxShadow(color: boxShadowColor, blurRadius: 10)]),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    child: Row(
                      children: [
                        Image.asset(
                          height: 30,
                          width: 30,
                          controller.moods.firstWhere(
                                (mood) => mood['label'] == moodEntry['mood'],
                                orElse: () => {'image': ''},
                              )['image'] ??
                              '',
                        ),
                        5.kw,
                        ContentProvider(
                          content: "${moodEntry['mood']}",
                          fontSize: 17,
                          isBold: true,
                        ),
                      ],
                    ),
                  ),
                  10.kh,
                  ContentProvider(
                    content: "${moodEntry['date'] ?? 'Unknown'}",
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ],
              ),
              5.kh,
              ...List.generate(controller.maxQuestions, (i) {
                if (moodEntry.containsKey("q$i") &&
                    moodEntry.containsKey("a$i")) {
                  return Container(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 0, vertical: 5),
                    // padding: const EdgeInsets.all(5.0),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        color: scaffoldColor,
                        boxShadow: [
                          BoxShadow(color: boxShadowColor, blurRadius: 2)
                        ]),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 0, horizontal: 10),
                      title: ContentProvider(
                        isBold: true,
                        fontSize: 15,
                        content: moodEntry["q$i"],
                        lineHeight: 1.25,
                      ),
                      subtitle: ContentProvider(
                        fontSize: 15,
                        content: moodEntry["a$i"],
                      ),
                    ),
                  );
                }
                return const SizedBox();
              }),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMoodSelection() {
    return Column(
      children: [
        Container(
          height: 160,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [themeColor, boxShadowColor],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.blue.shade100,
                blurRadius: 10,
                spreadRadius: 2,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Center(
            child: ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: controller.moods.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    controller
                        .saveSelectedMood(controller.moods[index]['label']);
                    String selectedMood = controller.moods[index]['label'];
                    List<Map<String, String>> relatedQuestions =
                        controller.getMoodQuestionsWithTip(selectedMood) ?? [];
                    // List<Map<String, String>> relatedQuestions =
                    //     controller.moodQuestions[selectedMood] ?? [];
                    Get.toNamed(
                      Routes.moodTrackerQuestions,
                      arguments: {
                        'mood': controller.moods[index],
                        'questions': relatedQuestions
                            .map((q) => Map<String, String>.from(q))
                            .toList(),
                      },
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 21,
                          backgroundImage:
                              AssetImage(controller.moods[index]['image']),
                        ),
                        const SizedBox(height: 15),
                        ContentProvider(
                          fontSize: 15,
                          content: controller.moods[index]['label'],
                          color: scaffoldColor,
                          fontWeight: FontWeight.w700,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
