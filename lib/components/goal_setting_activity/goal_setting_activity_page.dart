import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/goal_setting_activity/goal_setting_activity_service.dart';
import 'package:research_app/utils/appextensions.dart';

class GoalSettingActivityPage extends StatelessWidget {
  GoalSettingActivityPage({super.key});

  // final GoalSettingActivityController controller =
  //     Get.put(GoalSettingActivityController());
  final GoalSettingActivityService service =
      Get.find<GoalSettingActivityService>();
  final List<String> weekDays = ['M', 'T', 'W', 'T', 'F', 'S', 'S'];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const ContentProvider(
          fontWeight: FontWeight.w500,
          content: "Create space for growth, healing, and self-care. Set your own goals and add reminders to stay on track.",
        ),
        15.kh,
        Expanded(
          child: Obx(() {
            if (service.goals.isNotEmpty) {
              return ListView.builder(
                itemCount: service.goals.length,
                itemBuilder: (context, index) {
                  final goal = service.goals[index];
                  final List<bool> schedule = goal['days'] as List<bool>;

                  return Column(
                    children: [
                      Card(
                        shadowColor: boxShadowColor,
                        elevation: 5,
                        color: scaffoldColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        margin: const EdgeInsets.all(2),
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        ContentProvider(
                                          content: goal['title'],
                                          fontWeight: FontWeight.w700,
                                          fontSize: 17,
                                        ),
                                        1.kh,
                                        ContentProvider(
                                          content: goal['category'],
                                          color: darkBoxShadowColor,
                                          fontSize: 13,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              10.kh,
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: List.generate(7, (i) {
                                  return GestureDetector(
                                    onTap: () {
                                      bool newValue = !schedule[i];
                                      service.updateGoalDay(
                                          goal['id'], i, newValue);
                                    },
                                    child: CircleAvatar(
                                      radius: 15,
                                      backgroundColor: schedule[i]
                                          ? themeColor
                                          : Colors.grey[300],
                                      child: Text(
                                        weekDays[i],
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: schedule[i]
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ],
                          ),
                        ),
                      ),
                      10.kh,
                    ],
                  );
                },
              );
            } else {
              return const Center(
                child: ContentProvider(
                  content: "No Goals Added Yet",
                ),
              );
            }
          }),
        ),
        // Obx(() {
        //   return service.goals.isNotEmpty
        //       ? Expanded(
        //           child: Obx(() => ListView.builder(
        //                 itemCount: service.goals.length,
        //                 itemBuilder: (context, index) {
        //                   final goal = service.goals[index];
        //                   final List<bool> schedule =
        //                       goal['days'] as List<bool>;
        //
        //                   return Column(
        //                     children: [
        //                       Card(
        //                         shadowColor: boxShadowColor,
        //                         elevation: 5,
        //                         color: scaffoldColor,
        //                         shape: RoundedRectangleBorder(
        //                             borderRadius: BorderRadius.circular(12)),
        //                         margin: const EdgeInsets.all(2),
        //                         child: Padding(
        //                           padding: const EdgeInsets.all(16.0),
        //                           child: Column(
        //                             crossAxisAlignment: CrossAxisAlignment.start,
        //                             children: [
        //                               Row(
        //                                 children: [
        //                                   Expanded(
        //                                     child: Column(
        //                                       crossAxisAlignment:
        //                                           CrossAxisAlignment.start,
        //                                       children: [
        //                                         ContentProvider(content:goal['title'],fontWeight: FontWeight.w700,fontSize: 17,),
        //                                         1.kh,
        //                                         ContentProvider(content:goal['category'],color: darkBoxShadowColor,fontSize: 13,),
        //                                       ],
        //                                     ),
        //                                   ),
        //                                 ],
        //                               ),
        //                               10.kh,
        //                               Row(
        //                                 mainAxisAlignment:
        //                                     MainAxisAlignment.spaceBetween,
        //                                 children: List.generate(7, (i) {
        //                                   return GestureDetector(
        //                                     onTap: () {
        //                                       bool newValue = !schedule[i];
        //                                       service.updateGoalDay(
        //                                           goal['id'], i, newValue);
        //                                     },
        //                                     child: CircleAvatar(
        //                                       radius: 15,
        //                                       backgroundColor: schedule[i]
        //                                           ? themeColor
        //                                           : Colors.grey[300],
        //                                       child: Text(
        //                                         weekDays[i],
        //                                         style: TextStyle(
        //                                             fontSize: 12,
        //                                             color: schedule[i]
        //                                                 ? Colors.white
        //                                                 : Colors.black),
        //                                       ),
        //                                     ),
        //                                   );
        //                                 }),
        //                               ),
        //                             ],
        //                           ),
        //                         ),
        //                       ),
        //                       10.kh,
        //                     ],
        //                   );
        //                 },
        //               )),
        //         )
        //       : Column(
        //         children: [
        //           100.kh,
        //           const Text("No Goals Added Yet"),
        //         ],
        //       );
        // }),
      ],
    );
  }
}
