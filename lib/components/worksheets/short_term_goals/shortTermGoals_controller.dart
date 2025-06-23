import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class ShortTermGoalsController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;

  final worksheetOverview = [
    "Clarify the Long-Term Goal",
    "Identify Milestones",
    "Set Mini-Deadlines",
    "Track Progress",
    "Evaluate and Adjust",
  ];

  // TextEditingControllers for each input field
  final longTermGoalController = TextEditingController();
  final goalReasonsController = TextEditingController();
  final milestonesController = TextEditingController();
  final miniMilestoneController = TextEditingController();
  final miniDeadlineController1 = TextEditingController();
  final miniDeadlineController2 = TextEditingController();
  final miniDeadlineController3 = TextEditingController();
  final miniDeadlineController4 = TextEditingController();
  final trackingMethodController = TextEditingController();
  final trackingFrequencyController = TextEditingController();
  final successesController = TextEditingController();
  final obstaclesController = TextEditingController();
  final adjustmentsController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    longTermGoalController.dispose();
    goalReasonsController.dispose();
    milestonesController.dispose();
    miniMilestoneController.dispose();
    miniDeadlineController1.dispose();
    miniDeadlineController2.dispose();
    miniDeadlineController3.dispose();
    miniDeadlineController4.dispose();
    trackingMethodController.dispose();
    trackingFrequencyController.dispose();
    successesController.dispose();
    obstaclesController.dispose();
    adjustmentsController.dispose();
    super.onClose();
  }

  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_long_term_goal': {
          'question': 'My big project or goal:',
          'answer': longTermGoalController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_goal_reasons': {
          'question': 'Why it matters to me:',
          'answer': goalReasonsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_milestones': {
          'question': 'Major checkpoints:',
          'answer': milestonesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_mini_milestone': {
          'question': 'Milestone:',
          'answer': miniMilestoneController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_mini_deadline': {
          'question': 'Deadline:',
          'answer1': miniDeadlineController1.text,
          'answer2': miniDeadlineController2.text,
          'answer3': miniDeadlineController3.text,
          'answer4': miniDeadlineController4.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_tracking_method': {
          'question': 'Tracking Method:',
          'answer': trackingMethodController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_tracking_frequency': {
          'question': 'Tracking Frequency:',
          'answer': trackingFrequencyController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q8_successes': {
          'question': 'Successes:',
          'answer': successesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q9_obstacles': {
          'question': 'Obstacles:',
          'answer': obstaclesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q10_adjustments': {
          'question': 'Adjustments:',
          'answer': adjustmentsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('short_term_goals_worksheet', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  void loadWorksheetData(String userId) async {
    final data = await fetchWorkSheetData('short_term_goals_worksheet', userId);
    if (data != null) {
      longTermGoalController.text = data['q1_long_term_goal']?['answer'] ?? '';
      goalReasonsController.text = data['q2_goal_reasons']?['answer'] ?? '';
      milestonesController.text = data['q3_milestones']?['answer'] ?? '';
      miniMilestoneController.text = data['q4_mini_milestone']?['answer'] ?? '';
      miniDeadlineController1.text = data['q5_mini_deadline']?['answer1'] ?? '';
      miniDeadlineController2.text = data['q5_mini_deadline']?['answer2'] ?? '';
      miniDeadlineController3.text = data['q5_mini_deadline']?['answer3'] ?? '';
      miniDeadlineController4.text = data['q5_mini_deadline']?['answer4'] ?? '';
      trackingMethodController.text = data['q6_tracking_method']?['answer'] ?? '';
      trackingFrequencyController.text = data['q7_tracking_frequency']?['answer'] ?? '';
      successesController.text = data['q8_successes']?['answer'] ?? '';
      obstaclesController.text = data['q9_obstacles']?['answer'] ?? '';
      adjustmentsController.text = data['q10_adjustments']?['answer'] ?? '';
    }
  }
}
