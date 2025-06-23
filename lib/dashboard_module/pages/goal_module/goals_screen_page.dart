import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/goal_setting_activity/goal_setting_activity_service.dart';
import 'package:research_app/components/goal_setting_activity/goal_setting_activity_page.dart';
import 'package:research_app/dashboard_module/pages/goal_module/goals_screen_controller.dart';

class GoalsPage extends StatelessWidget {
  GoalsPage({super.key});
  final GoalsScreenController controller = Get.put(GoalsScreenController());
  final GoalSettingActivityService service = Get.find<GoalSettingActivityService>();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed:() {
              service.showAddGoalDialog(context);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
              margin: const EdgeInsets.only(right: 0,bottom: 0,top: 50),
              decoration: BoxDecoration(
                color: themeColor,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text("+", style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold)),
            ),
          ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GoalSettingActivityPage(),
      ),
    );
  }
}
