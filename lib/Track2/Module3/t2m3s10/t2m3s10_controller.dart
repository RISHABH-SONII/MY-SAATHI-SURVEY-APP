import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T2m3s10Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  //local variable's
  TimeOfDay selectedTime = TimeOfDay.now();
  TextEditingController timerController = TextEditingController();
  TextEditingController activityController = TextEditingController();
  RxString todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now()).obs;
  var activityList = <Map<String, dynamic>>[].obs; // observable list
  var position = 0.obs;
  RxInt pleasureValue = 0.obs;
  RxInt masteryValue = 0.obs;
  late int tempPleasure;
  late int tempMastery;
  DateTime nowDate = DateTime.now();
  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      nowDate = DateTime(nowDate.year, nowDate.month, nowDate.day);
      screenTimeService
          .logScreenEntry(userId!, "track-2", "module-3", "screen-10")
          .then((ref) {
        activityDocRef = ref;
        loadActivityList();
      });
    }
  }

  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef: activityDocRef!,
      );
    }
    super.onClose();
  }

  void decreaseDate() {
    DateTime currentDate = DateFormat('yyyy-MM-dd').parse(todayDate.value);
    todayDate.value = DateFormat('yyyy-MM-dd').format(currentDate.subtract(Duration(days: 1)));
    print("In decrease function: ${todayDate.value}");
    checkActivityUpdate();
  }

  void increaseDate() {
    DateTime nowDate = DateTime.now();
    nowDate = DateTime(nowDate.year, nowDate.month, nowDate.day);
    DateTime currentDate = DateFormat('yyyy-MM-dd').parse(todayDate.value);
    print("CurrentDate: $currentDate");
    print("todayDate: $todayDate");
    if(currentDate == nowDate){
      todayDate.value = todayDate.value;
    }
    else{
      todayDate.value = DateFormat('yyyy-MM-dd').format(currentDate.add(Duration(days: 1)));
    }
    checkActivityUpdate();
  }

  Future<void> selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: selectedTime,
    );
    if (pickedTime != null && pickedTime != selectedTime) {
      selectedTime = pickedTime;
      final formattedTime = pickedTime.format(context);
      timerController.text = formattedTime;
      // timerController.text = "${selectedTime.value.hour}.${selectedTime.value.minute}";
    }
  }

  void loadActivityList() async {
    final data =
        await fetchActivities(userId!, todayDate.value.toString(), "track-2module-3screen-10");
    if (data != null) {
      final processed = _formatAndSortActivitiesByPosition(data);
      activityList.assignAll(processed);
      print("activityList length : ${activityList.length}");
      position.value = activityList.length;
    }
  }

  void checkActivityUpdate() async {
    if (userId != null && todayDate.isNotEmpty) {
      final data =
          await fetchActivities(userId!, todayDate.value.toString(), "track-2module-3screen-10");
      if (data != null) {
        final processed = _formatAndSortActivitiesByPosition(data);
        activityList.assignAll(processed);
        // print("activityList: $activityList");
        position.value = activityList.length;
      }
    }
  }

  TimeOfDay parseTimeOfDay(String timeString) {
    final regex = RegExp(r'TimeOfDay\((\d+):(\d+)\)');
    final match = regex.firstMatch(timeString);
    if (match != null) {
      final hour = int.parse(match.group(1)!);
      final minute = int.parse(match.group(2)!);
      return TimeOfDay(hour: hour, minute: minute);
    } else {
      throw FormatException("Invalid TimeOfDay format: $timeString");
    }
  }

  Future<void> moveUp(int index) async {
    if (index <= 0) return;

    final temp = activityList[index];
    final prev = activityList[index - 1];

    // Swap positions in list
    activityList[index] = prev;
    activityList[index - 1] = temp;

    // Swap in FireStore
    await Future.wait([
      updateActivityPosition("track-2module-3screen-10", userId.toString(),
          todayDate.value.toString(), temp['docId'], index - 1),
      updateActivityPosition("track-2module-3screen-10", userId.toString(),
          todayDate.value.toString(), prev['docId'], index),
    ]);
  }

  Future<void> moveDown(int index) async {
    if (index >= activityList.length - 1) return;

    final temp = activityList[index];
    final next = activityList[index + 1];

    // Swap positions
    activityList[index] = next;
    activityList[index + 1] = temp;

    // Update FireStore
    await Future.wait([
      updateActivityPosition("track-2module-3screen-10", userId.toString(),
          todayDate.value.toString(), temp['docId'], index + 1),
      updateActivityPosition("track-2module-3screen-10", userId.toString(),
          todayDate.value.toString(), next['docId'], index),
    ]);
  }

  Future<void> onChangePleasure(int index) async {
    final docId = activityList[index]['docId'];
    activityList[index]['pleasureValue'] = pleasureValue.value;

    await updatePleasureMasteryValue(
      "track-2module-3screen-10",
      userId!,
      todayDate.value.toString(),
      docId,
      pleasureValue: pleasureValue.value,
    );
  }

  Future<void> onChangeMastery(int index) async {
    final docId = activityList[index]['docId'];
    activityList[index]['masteryValue'] = masteryValue.value;

    await updatePleasureMasteryValue(
      "track-2module-3screen-10",
      userId!,
      todayDate.value.toString(),
      docId,
      masteryValue: masteryValue.value,
    );
  }

  List<Map<String, dynamic>> _formatAndSortActivitiesByPosition(
      List<Map<String, dynamic>> data) {
    final now = DateTime.now();

    final formattedData = data.map((activity) {
      final TimeOfDay tod = parseTimeOfDay(activity['time']);
      final dateTime =
          DateTime(now.year, now.month, now.day, tod.hour, tod.minute);

      return {
        ...activity,
        'timeOfDayObj': tod,
        'dateTime': dateTime,
      };
    }).toList();

    formattedData
        .sort((a, b) => (a['position'] as int).compareTo(b['position'] as int));

    return formattedData.map((activity) {
      final formattedTime = DateFormat.jm().format(activity['dateTime']);
      final updatedActivity = {
        ...activity,
        'time': formattedTime,
      };
      updatedActivity.remove('dateTime');
      return updatedActivity;
    }).toList();
  }
}
