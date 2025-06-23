import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class TimeManagementController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;

  final worksheetOverview = [
    "Analyze Current Time Use",
    "Set Priorities",
    "Choose a Time-Management Technique",
    "Eliminate Distractions",
    "Review and Reflect",
  ];

  final List<Map<String, String>> timeManagementTechniques = [
    {
      "title": "1. Eisenhower Matrix:",
      "content":
      "Helps prioritize tasks by categorizing them as either urgent and important, important but not urgent, urgent but not important, or neither urgent nor important. "
          "E.g, A project deadline (important and urgent), a meeting (urgent but not necessarily important), and a personal errand (neither urgent nor important)."
    },
    {
      "title": "2. Pomodoro Technique:",
      "content":
      "Enhances focus and productivity by breaking down work into focused intervals (Pomodoros) with short breaks. "
          "Focus on writing a report for 25 minutes, take a short break (5 mins), then repeat."
    },
    {
      "title": "3. Time Blocking:",
      "content":
      "Allocating specific time slots for tasks to ensure that each task receives the attention it needs. "
          "E.g. - Schedule 2 hours in the morning for focused work, 1 hour for meetings, and 30 minutes for email."
    },
  ];

  // TextEditingControllers for all input fields
  TextEditingController activityLogController = TextEditingController();
  TextEditingController reflectionController = TextEditingController();
  TextEditingController mustDoController = TextEditingController();
  TextEditingController shouldDoController = TextEditingController();
  TextEditingController wantToDoController = TextEditingController();
  TextEditingController methodController = TextEditingController();
  TextEditingController implementationController = TextEditingController();
  TextEditingController distractionController = TextEditingController();
  TextEditingController strategyController = TextEditingController();
  TextEditingController whatWorkedWellController = TextEditingController();
  TextEditingController whatToChangeController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    activityLogController.dispose();
    reflectionController.dispose();
    mustDoController.dispose();
    shouldDoController.dispose();
    wantToDoController.dispose();
    methodController.dispose();
    implementationController.dispose();
    distractionController.dispose();
    strategyController.dispose();
    whatWorkedWellController.dispose();
    whatToChangeController.dispose();
    super.onClose();
  }

  /// Save Time Management Worksheet Data to Firestore
  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_activity_log': {
          'question': 'Activity Log',
          'answer': activityLogController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_reflection': {
          'question': 'Which activities took more time than expected?',
          'answer': reflectionController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_must_do': {
          'question': 'Must Do',
          'answer': mustDoController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_should_do': {
          'question': 'Should Do',
          'answer': shouldDoController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_want_to_do': {
          'question': 'Want to Do',
          'answer': wantToDoController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_method': {
          'question': 'Method',
          'answer': methodController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_implementation': {
          'question': 'How I’ll implement it',
          'answer': implementationController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q8_distraction': {
          'question': 'Distraction',
          'answer': distractionController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q9_strategy': {
          'question': 'Strategy',
          'answer': strategyController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q10_what_worked': {
          'question': 'What worked well?',
          'answer': whatWorkedWellController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q11_what_to_change': {
          'question': 'What I’ll change next time',
          'answer': whatToChangeController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('time_management_worksheet_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  /// Load Time Management Worksheet Data from Firestore
  void loadWorksheetData(String userId) async {
    final data = await fetchWorkSheetData('time_management_worksheet_responses', userId);
    if (data != null) {
      activityLogController.text = data['q1_activity_log']?['answer'] ?? '';
      reflectionController.text = data['q2_reflection']?['answer'] ?? '';
      mustDoController.text = data['q3_must_do']?['answer'] ?? '';
      shouldDoController.text = data['q4_should_do']?['answer'] ?? '';
      wantToDoController.text = data['q5_want_to_do']?['answer'] ?? '';
      methodController.text = data['q6_method']?['answer'] ?? '';
      implementationController.text = data['q7_implementation']?['answer'] ?? '';
      distractionController.text = data['q8_distraction']?['answer'] ?? '';
      strategyController.text = data['q9_strategy']?['answer'] ?? '';
      whatWorkedWellController.text = data['q10_what_worked']?['answer'] ?? '';
      whatToChangeController.text = data['q11_what_to_change']?['answer'] ?? '';
    }
  }
}
