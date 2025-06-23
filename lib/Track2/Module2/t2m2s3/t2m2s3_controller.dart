import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'package:intl/intl.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T2m2s3Controller extends GetxController {

  //firebase variable's
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  // local variable's
  // TimeOfDay selectedTime = TimeOfDay.now();
  // TextEditingController timerController = TextEditingController();
  // TextEditingController activityController = TextEditingController();
  // String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  // var activityList = <Map<String, dynamic>>[].obs; // observable list
  // var position = 0.obs;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-2", "module-2", "screen-3")
          .then((ref) {
        activityDocRef = ref;
      });
      // loadActivityList();
    }
  }
  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef:activityDocRef!,
      );
    }
    super.onClose();
  }

  // Future<void> selectTime(BuildContext context) async {
  //   final TimeOfDay? pickedTime = await showTimePicker(
  //     context: context,
  //     initialTime: selectedTime,
  //   );
  //   if (pickedTime != null && pickedTime != selectedTime) {
  //     selectedTime = pickedTime;
  //     final formattedTime = pickedTime.format(context);
  //     timerController.text = formattedTime;
  //     // timerController.text = "${selectedTime.value.hour}.${selectedTime.value.minute}";
  //   }
  // }

  // void loadActivityList() async {
  //   final data = await fetchActivities(userId!, todayDate, "track-2module-2screen-3");
  //   if (data != null) {
  //     final processed = _formatAndSortActivitiesByPosition(data);
  //     activityList.assignAll(processed);
  //     print("activityList length : ${activityList.length}");
  //     position.value = activityList.length;
  //   }
  // }
  //
  // void checkActivityUpdate() async {
  //   if (userId != null && todayDate.isNotEmpty) {
  //     final data = await fetchActivities(userId!, todayDate, "track-2module-2screen-3");
  //     if (data != null) {
  //       final processed = _formatAndSortActivitiesByPosition(data);
  //       activityList.assignAll(processed);
  //       print("activityList: $activityList");
  //       position.value = activityList.length;
  //     }
  //   }
  // }

  // TimeOfDay parseTimeOfDay(String timeString) {
  //   final regex = RegExp(r'TimeOfDay\((\d+):(\d+)\)');
  //   final match = regex.firstMatch(timeString);
  //   if (match != null) {
  //     final hour = int.parse(match.group(1)!);
  //     final minute = int.parse(match.group(2)!);
  //     return TimeOfDay(hour: hour, minute: minute);
  //   } else {
  //     throw FormatException("Invalid TimeOfDay format: $timeString");
  //   }
  // }

  // Future<void> moveUp(int index) async {
  //   if (index <= 0) return;
  //
  //   final temp = activityList[index];
  //   final prev = activityList[index - 1];
  //
  //   // Swap positions in list
  //   activityList[index] = prev;
  //   activityList[index - 1] = temp;
  //
  //   // Swap in FireStore
  //   await Future.wait([
  //     updateActivityPosition("track-2module-2screen-3",userId.toString(), todayDate, temp['docId'], index - 1),
  //     updateActivityPosition("track-2module-2screen-3",userId.toString(), todayDate, prev['docId'], index),
  //   ]);
  // }
  // Future<void> moveDown(int index) async {
  //   if (index >= activityList.length - 1) return;
  //
  //   final temp = activityList[index];
  //   final next = activityList[index + 1];
  //
  //   // Swap positions
  //   activityList[index] = next;
  //   activityList[index + 1] = temp;
  //
  //   // Update FireStore
  //   await Future.wait([
  //     updateActivityPosition("track-2module-2screen-3",userId.toString(), todayDate, temp['docId'], index + 1),
  //     updateActivityPosition("track-2module-2screen-3",userId.toString(), todayDate, next['docId'], index),
  //   ]);
  // }

  // List<Map<String, dynamic>> _formatAndSortActivitiesByPosition(List<Map<String, dynamic>> data) {
  //   final now = DateTime.now();
  //
  //   final formattedData = data.map((activity) {
  //     final TimeOfDay tod = parseTimeOfDay(activity['time']);
  //     final dateTime = DateTime(now.year, now.month, now.day, tod.hour, tod.minute);
  //
  //     return {
  //       ...activity,
  //       'timeOfDayObj': tod,
  //       'dateTime': dateTime,
  //     };
  //   }).toList();
  //
  //   formattedData.sort((a, b) => (a['position'] as int).compareTo(b['position'] as int));
  //
  //   return formattedData.map((activity) {
  //     final formattedTime = DateFormat.jm().format(activity['dateTime']);
  //     final updatedActivity = {
  //       ...activity,
  //       'time': formattedTime,
  //     };
  //     updatedActivity.remove('dateTime');
  //     return updatedActivity;
  //   }).toList();
  // }
  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //         userId!, "track-2", "module-2", "screen-3");
  //   }
  // }
}
