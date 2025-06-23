import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class StressManagementController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;

  final worksheetOverview = [
    "Identify Stress Triggers",
    "Learn Coping Strategies",
    "Practice Relaxation Techniques",
    "Plan Ongoing Self-Care",
    "Reflect on Results",
  ];

  // TextEditingControllers for each section
  TextEditingController stressTriggersController = TextEditingController();
  TextEditingController copingTriggerController = TextEditingController();
  TextEditingController copingStrategiesController = TextEditingController();
  TextEditingController relaxationTechniqueController = TextEditingController();
  TextEditingController practicePlanController = TextEditingController();
  TextEditingController selfCareListController = TextEditingController();
  TextEditingController routineController = TextEditingController();
  TextEditingController effectiveReductionController = TextEditingController();
  TextEditingController improvementGoalsController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    stressTriggersController.dispose();
    copingTriggerController.dispose();
    copingStrategiesController.dispose();
    relaxationTechniqueController.dispose();
    practicePlanController.dispose();
    selfCareListController.dispose();
    routineController.dispose();
    effectiveReductionController.dispose();
    improvementGoalsController.dispose();
    super.onClose();
  }

  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_stress_triggers': {
          'question': 'Top stress triggers',
          'answer': stressTriggersController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_coping_trigger': {
          'question': 'Trigger',
          'answer': copingTriggerController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_coping_strategies': {
          'question': 'Possible strategies',
          'answer': copingStrategiesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_relaxation_technique': {
          'question': 'Relaxation technique to try',
          'answer': relaxationTechniqueController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_practice_plan': {
          'question': 'When and how often I’ll practice',
          'answer': practicePlanController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_self_care_list': {
          'question': 'My self-care list',
          'answer': selfCareListController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_routine': {
          'question': 'Daily or weekly routine',
          'answer': routineController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q8_effective_reduction': {
          'question': 'What reduced my stress effectively?',
          'answer': effectiveReductionController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q9_improvement_goals': {
          'question': 'What I want to improve',
          'answer': improvementGoalsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('stress_management_worksheet_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  void loadWorksheetData(String userId) async {
    final data = await fetchWorkSheetData('stress_management_worksheet_responses', userId);
    if (data != null) {
      stressTriggersController.text = data['q1_stress_triggers']?['answer'] ?? '';
      copingTriggerController.text = data['q2_coping_trigger']?['answer'] ?? '';
      copingStrategiesController.text = data['q3_coping_strategies']?['answer'] ?? '';
      relaxationTechniqueController.text = data['q4_relaxation_technique']?['answer'] ?? '';
      practicePlanController.text = data['q5_practice_plan']?['answer'] ?? '';
      selfCareListController.text = data['q6_self_care_list']?['answer'] ?? '';
      routineController.text = data['q7_routine']?['answer'] ?? '';
      effectiveReductionController.text = data['q8_effective_reduction']?['answer'] ?? '';
      improvementGoalsController.text = data['q9_improvement_goals']?['answer'] ?? '';
    }
  }
}
