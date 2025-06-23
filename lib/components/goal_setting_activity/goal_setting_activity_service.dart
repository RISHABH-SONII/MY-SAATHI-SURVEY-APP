import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/utils/appextensions.dart';

class GoalSettingActivityService extends GetxService {
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  var goals = <Map<String, dynamic>>[].obs;
  List<Map<String, String>> currentWeekDays = [];

  @override
  void onInit() {
    super.onInit();
    currentWeekDays = _getCurrentWeekDays();
    fetchGoals();
  }

  List<Map<String, String>> _getCurrentWeekDays() {
    DateTime now = DateTime.now();
    DateTime monday = now.subtract(Duration(days: now.weekday - 1));

    return List.generate(7, (i) {
      DateTime date = monday.add(Duration(days: i));
      return {
        "day": i.toString(),
        "date":
            "${date.year}-${_twoDigits(date.month)}-${_twoDigits(date.day)}",
        "fullDate": date.toIso8601String(),
      };
    });
  }

  String _twoDigits(int n) => n.toString().padLeft(2, '0');

  Future<void> fetchGoals() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    try {
      final fetchedGoals = await fetchUserGoals(uid);
      goals.value = fetchedGoals
          .map((g) => {
                ...g,
                'days': List<bool>.filled(7, false),
              })
          .toList();
      await _updateLocalDaysStatus();
    } catch (e) {
      showSnackbar('Error', 'Failed to fetch goals');
    }
  }

  Future<void> _updateLocalDaysStatus() async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    for (var goal in goals) {
      try {
        for (int i = 0; i < currentWeekDays.length; i++) {
          final status = await fetchDayStatus(
            uid,
            goal['id'],
            currentWeekDays[i]['date']!,
          );
          goal['days'][i] = status;
        }
      } catch (e) {
        print('Error updating days status: $e');
      }
    }
    goals.refresh();
  }

  Future<void> addGoal(String title, String category) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;

    try {
      final goalId = await addGoalToFirestore(uid, title, category);
      goals.add({
        'id': goalId,
        'title': title,
        'category': category,
        'days': List<bool>.filled(7, false), // Local state only
      });

      showSnackbar('Success', 'Goal added!');
    } catch (e) {
      showSnackbar('Error', 'Failed to add goal');
    }
  }

  Future<void> updateGoalDay(
      String goalId, int dayIndex, bool isChecked) async {
    if (dayIndex < 0 || dayIndex >= currentWeekDays.length) return;

    final dayData = currentWeekDays[dayIndex];
    final uid = _auth.currentUser?.uid;
    if (uid == null || dayData['date'] == null || dayData['fullDate'] == null)
      return;
    try {
      await updateGoalLog(
        uid,
        goalId,
        dayData['date']!,
        dayData['fullDate']!,
        dayData['day']!,
        isChecked,
      );

      final goalIndex = goals.indexWhere((g) => g['id'] == goalId);
      if (goalIndex != -1) {
        goals[goalIndex]['days'][dayIndex] = isChecked;
        goals.refresh();
      }
    } catch (e) {
      showSnackbar('Error', 'Failed to update goal');
    }
  }

  void showAddGoalDialog(BuildContext context) {
    String title = '';
    String category = 'Managing Worry';
    final categories = ['Managing Worry', 'Overcoming Negativity', 'Mastering Emotions','Self Made'];

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) => AlertDialog(
        title: const ContentProvider(
          content: 'Add Goal',
          isBold: true,
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CommonTextField(
                labelText: 'Goal Name',
                onChanged: (value) => title = value,
              ),
              20.kh,
              DropdownButtonFormField<String>(
                value: category,
                items: categories
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (value) => category = value ?? category,
                decoration: InputDecoration(
                  labelText: 'Category',
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: boxShadowColor,
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: boxShadowColor,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(
                      color: themeColor,
                      width: 1,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          CommonButton(
            onTap: () {
              if (title.trim().isNotEmpty) {
                addGoal(title.trim(), category);
                Navigator.pop(context);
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
