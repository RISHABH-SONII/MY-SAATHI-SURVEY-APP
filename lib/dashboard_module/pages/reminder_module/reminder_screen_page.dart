import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/reminder_setting_activity/reminder_setting_activity_page.dart';
import 'package:research_app/dashboard_module/pages/reminder_module/reminder_screen_controller.dart';

class ReminderScreenPage extends StatelessWidget {
  ReminderScreenPage({super.key});
  final ReminderScreenController controller = Get.put(ReminderScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ReminderSettingActivityPage(),
      ),
    );
  }
}
