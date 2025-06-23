import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class BeingAssertiveController extends GetxController {
  final String? userId = FirebaseAuth.instance.currentUser?.uid;

  final worksheetOverview = [
    "Recognize Communication Styles",
    "Practice “I-Statements”",
    "Learn Active Listening",
    "Role-Play Scenarios",
    "Reflect and Set Goals",
  ];

  // Section A
  final passiveController = TextEditingController();
  final aggressiveController = TextEditingController();
  final assertiveController = TextEditingController();

  // Section B
  final iStatement1Controller = TextEditingController();
  final iStatement2Controller = TextEditingController();
  final iStatement3Controller = TextEditingController();

  // Section C
  final activeListeningBehaviorsController = TextEditingController();
  final summaryController = TextEditingController();

  // Section D
  final rolePlayScenarioController = TextEditingController();
  final assertiveResponseController = TextEditingController();

  // Section E
  final applyAssertivenessController = TextEditingController();
  final personalGoalController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    passiveController.dispose();
    aggressiveController.dispose();
    assertiveController.dispose();
    iStatement1Controller.dispose();
    iStatement2Controller.dispose();
    iStatement3Controller.dispose();
    activeListeningBehaviorsController.dispose();
    summaryController.dispose();
    rolePlayScenarioController.dispose();
    assertiveResponseController.dispose();
    applyAssertivenessController.dispose();
    personalGoalController.dispose();
    super.onClose();
  }

  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_passive': {
          'question': 'Passive style description',
          'answer': passiveController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_aggressive': {
          'question': 'Aggressive style description',
          'answer': aggressiveController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_assertive': {
          'question': 'Assertive style description',
          'answer': assertiveController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_i_statement_1': {
          'question': 'I-Statement Example 1',
          'answer': iStatement1Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_i_statement_2': {
          'question': 'I-Statement Example 2',
          'answer': iStatement2Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_i_statement_3': {
          'question': 'I-Statement Example 3',
          'answer': iStatement3Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_active_listening': {
          'question': 'Behaviors that show active listening',
          'answer': activeListeningBehaviorsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q8_summary': {
          'question': 'Summary of partner’s perspective',
          'answer': summaryController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q9_scenario': {
          'question': 'Role-play Scenario',
          'answer': rolePlayScenarioController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q10_assertive_response': {
          'question': 'Assertive Response',
          'answer': assertiveResponseController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q11_apply_assertiveness': {
          'question': 'When can I apply assertiveness',
          'answer': applyAssertivenessController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q12_personal_goal': {
          'question': 'Personal Goal',
          'answer': personalGoalController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('being_assertive_worksheet_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  void loadWorksheetData(String userId) async {
    final data = await fetchWorkSheetData('being_assertive_worksheet_responses', userId);
    if (data != null) {
      passiveController.text = data['q1_passive']?['answer'] ?? '';
      aggressiveController.text = data['q2_aggressive']?['answer'] ?? '';
      assertiveController.text = data['q3_assertive']?['answer'] ?? '';
      iStatement1Controller.text = data['q4_i_statement_1']?['answer'] ?? '';
      iStatement2Controller.text = data['q5_i_statement_2']?['answer'] ?? '';
      iStatement3Controller.text = data['q6_i_statement_3']?['answer'] ?? '';
      activeListeningBehaviorsController.text = data['q7_active_listening']?['answer'] ?? '';
      summaryController.text = data['q8_summary']?['answer'] ?? '';
      rolePlayScenarioController.text = data['q9_scenario']?['answer'] ?? '';
      assertiveResponseController.text = data['q10_assertive_response']?['answer'] ?? '';
      applyAssertivenessController.text = data['q11_apply_assertiveness']?['answer'] ?? '';
      personalGoalController.text = data['q12_personal_goal']?['answer'] ?? '';
    }
  }
}
