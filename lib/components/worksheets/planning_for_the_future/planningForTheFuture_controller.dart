import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class PlanningForTheFutureController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;

  final worksheetOverview = [
    "Visualize Your Future Self",
    "Explore Different Possibilities",
    "Use Backcasting",
    "Identify Resources",
    "Create a Flexible Timeline",
  ];

  // A Section
  TextEditingController dailyRoutineController = TextEditingController();
  TextEditingController interestsStrengthsController = TextEditingController();
  TextEditingController valuesController = TextEditingController();

  // B Section
  TextEditingController pathAController = TextEditingController();
  TextEditingController pathBController = TextEditingController();
  TextEditingController pathADayController = TextEditingController();
  TextEditingController pathBDayController = TextEditingController();

  // C Section
  TextEditingController futureDescriptionController = TextEditingController();
  TextEditingController year2028Controller = TextEditingController();
  TextEditingController year2027Controller = TextEditingController();
  TextEditingController nextYearController = TextEditingController();

  // D Section
  TextEditingController resourcesController = TextEditingController();

  // E Section
  TextEditingController keyCheckpointsController = TextEditingController();
  TextEditingController potentialAdjustmentsController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    dailyRoutineController.dispose();
    interestsStrengthsController.dispose();
    valuesController.dispose();
    pathAController.dispose();
    pathBController.dispose();
    pathADayController.dispose();
    pathBDayController.dispose();
    futureDescriptionController.dispose();
    year2028Controller.dispose();
    year2027Controller.dispose();
    nextYearController.dispose();
    resourcesController.dispose();
    keyCheckpointsController.dispose();
    potentialAdjustmentsController.dispose();
    super.onClose();
  }

  // Save to Firestore
  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_daily_routine': {
          'question': 'My daily routine',
          'answer': dailyRoutineController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_interests_strengths': {
          'question': 'My interests and strengths',
          'answer': interestsStrengthsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_values': {
          'question': 'My values',
          'answer': valuesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_path_a': {
          'question': 'Path A',
          'answer': pathAController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_path_b': {
          'question': 'Path B',
          'answer': pathBController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_path_a_day': {
          'question': 'Path A (typical day)',
          'answer': pathADayController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_path_b_day': {
          'question': 'Path B (typical day)',
          'answer': pathBDayController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q8_future_description': {
          'question': 'Future Description (e.g., "In 2029, I am...")',
          'answer': futureDescriptionController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q9_year_2028': {
          'question': 'What must happen in 2028?',
          'answer': year2028Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q10_year_2027': {
          'question': 'What must happen in 2027?',
          'answer': year2027Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q11_next_year': {
          'question': 'What must happen next year?',
          'answer': nextYearController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q12_resources': {
          'question': 'Resources (people, websites, clubs, mentors)',
          'answer': resourcesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q13_checkpoints': {
          'question': 'Key checkpoints',
          'answer': keyCheckpointsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q14_adjustments': {
          'question': 'Potential adjustments if circumstances change',
          'answer': potentialAdjustmentsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('planning_for_the_future_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  // Fetch from Firestore
  void loadWorksheetData(String userId) async {
    final data = await fetchWorkSheetData('planning_for_the_future_responses', userId);
    if (data != null) {
      dailyRoutineController.text = data['q1_daily_routine']?['answer'] ?? '';
      interestsStrengthsController.text = data['q2_interests_strengths']?['answer'] ?? '';
      valuesController.text = data['q3_values']?['answer'] ?? '';
      pathAController.text = data['q4_path_a']?['answer'] ?? '';
      pathBController.text = data['q5_path_b']?['answer'] ?? '';
      pathADayController.text = data['q6_path_a_day']?['answer'] ?? '';
      pathBDayController.text = data['q7_path_b_day']?['answer'] ?? '';
      futureDescriptionController.text = data['q8_future_description']?['answer'] ?? '';
      year2028Controller.text = data['q9_year_2028']?['answer'] ?? '';
      year2027Controller.text = data['q10_year_2027']?['answer'] ?? '';
      nextYearController.text = data['q11_next_year']?['answer'] ?? '';
      resourcesController.text = data['q12_resources']?['answer'] ?? '';
      keyCheckpointsController.text = data['q13_checkpoints']?['answer'] ?? '';
      potentialAdjustmentsController.text = data['q14_adjustments']?['answer'] ?? '';
    }
  }
}
