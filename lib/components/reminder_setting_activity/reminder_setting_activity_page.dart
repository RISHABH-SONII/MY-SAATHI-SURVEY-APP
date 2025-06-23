import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/reminder_setting_activity/reminder_setting_activity_service.dart';
import 'package:research_app/utils/appextensions.dart';

class ReminderSettingActivityPage extends StatelessWidget {
  ReminderSettingActivityPage({super.key});

  final ReminderSettingActivityService service =
      Get.find<ReminderSettingActivityService>();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Obx(() {
          return service.reminders.isNotEmpty
              ? Expanded(
                  child: Obx(() => ListView.builder(
                        itemCount: service.reminders.length,
                        itemBuilder: (context, index) {
                          final reminder = service.reminders[index];

                          return Column(
                            children: [
                              Card(
                                shadowColor: boxShadowColor,
                                elevation: 5,
                                color: scaffoldColor,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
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
                                                ContentProvider(content:reminder['reminderName'],fontWeight: FontWeight.w700,fontSize: 17,),
                                                1.kh,
                                                ContentProvider(content:reminder['moduleName'],color: darkBoxShadowColor,fontSize: 13,),
                                                5.kh,
                                                ContentProvider(content:reminder['selectedTime'],color: darkBoxShadowColor,fontSize: 13,),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              10.kh,
                            ],
                          );
                        },
                      )),
                )
              : const Center(child: Text("No Reminders Added Yet"));
        }),
      ],
    );
  }
}
