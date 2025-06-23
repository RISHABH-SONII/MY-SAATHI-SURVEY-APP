import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/utils/appextensions.dart';

class ReminderSettingActivityService extends GetxService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var reminders = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchReminders();
  }


  TimeOfDay parseTimeOfDay(String timeString) {
    final parts = timeString.split(':');
    return TimeOfDay(hour: int.parse(parts[0]), minute: int.parse(parts[1]));
  }


  Future<void> fetchReminders() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    try {
      final fetchedReminders = await fetchUserReminders(uid);
      reminders.value = fetchedReminders;
    } catch (e) {
      showSnackbar('Error', 'Failed to fetch goals');
    }
  }

  Future<void> addReminder(
      String reminderName, String moduleName, TimeOfDay? selectedTime) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    final formattedTime = selectedTime!.format(Get.context!);
    try {
      final reminderId = await addRemindersToFireStore(
          uid, reminderName, moduleName, formattedTime,);
      reminders.add({
        'reminderId': reminderId,
        'reminderName': reminderName,
        'moduleName': moduleName,
        'selectedTime': formattedTime,
      });
      showSnackbar('Success', 'Reminder added!');
    } catch (e) {
      showSnackbar('Error', e.toString());
    }
  }

  void showAddGoalDialog(BuildContext context, String trackId) {
    String reminderName = '';
    String moduleName = '';
    TimeOfDay? selectedTime;
    List<String> categories = [];
    TextEditingController selectedTimeController = TextEditingController();
    if(trackId == "track1"){
      categories = ['Thought traps', 'Muscle relaxation', 'Challenging and reshaping\nthoughts','Overcoming avoidance','Self compassion and\nmaintenance'];
    }
    else if(trackId == "track2"){
      categories = ['Identifying cycles of\nnegativity', 'Activity monitoring', 'Values, pleasure and mastery','Enjoyment experiments','Maintaining success'];
    }
    else{
      categories = ['To know your\nfeelings', 'Window of tolerance', 'Learning how to\nresist','To sit with your\nemotions','Acceptance of your\nemotions'];
    }

    moduleName = categories.first;

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) => AlertDialog(
        title: const ContentProvider(
          content: 'Add Reminder',
          isBold: true,
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Reminder Name
              CommonTextField(
                labelText: 'Reminder Name',
                onChanged: (value) => reminderName = value,
              ),
              20.kh,

              // Time Picker
              GestureDetector(
                onTap: () async {
                  final picked = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );
                  if (picked != null) {
                    selectedTime = picked;
                    selectedTimeController.text = picked.format(context);
                  }
                },
                child: CommonTextField(
                  maxLines: null,
                  controller: selectedTimeController,
                  isEnabled: false,
                  labelText: 'Pick Time',
                  hintText: selectedTime != null
                      ? selectedTime!.format(context)
                      : 'Select Time',
                  onChanged: (_) {},
                ),
              ),
              20.kh,

              // Module Name
              DropdownButtonFormField<String>(
                value: moduleName,
                items: categories
                    .map((e) => DropdownMenuItem(value: e, child:
                        Text(e),))
                    .toList(),
                onChanged: (value) {
                  moduleName = value ?? moduleName;
                },
                decoration: InputDecoration(
                  labelText: 'Module Name',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: boxShadowColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: boxShadowColor),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: themeColor),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          CommonButton(
            onTap: () {
              if (reminderName.trim().isNotEmpty && selectedTime != null) {
                // Save your data here
                addReminder(reminderName.trim(), moduleName, selectedTime!);
                Get.back();
              } else {
                // You can show a toast/snackbar if needed
              }
            },
            btnText: 'Add',
          ),
          CommonButton(
            onTap: () {
              Get.back();
            },
            btnText: 'Cancel',
          ),
        ],
      ),
    );
  }
}
