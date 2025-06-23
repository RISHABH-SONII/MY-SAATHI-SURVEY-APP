import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class AddressingAvoidanceController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;

  final worksheetOverview = [
    "Recognize Avoidance Patterns",
    "Identify Underlying Thoughts/Feelings",
    "Challenge and Reframe Beliefs",
    "Create an Action Plan",
    "Reflect on the Process",
  ];

  // TextEditingControllers for all inputs
  final avoidedSituationController = TextEditingController();
  final excusesController = TextEditingController();
  final emotionsDuringAvoidanceController = TextEditingController();
  final fearsOrBeliefsController = TextEditingController();
  final involvedEmotionsController = TextEditingController();
  final negativeBeliefController = TextEditingController();
  final reframedBeliefController = TextEditingController();
  final smallStepsController = TextEditingController();
  final shortTermGoalController = TextEditingController();
  final rewardController = TextEditingController();
  final selfReflectionController = TextEditingController();
  final feelingChangesController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    avoidedSituationController.dispose();
    excusesController.dispose();
    emotionsDuringAvoidanceController.dispose();
    fearsOrBeliefsController.dispose();
    involvedEmotionsController.dispose();
    negativeBeliefController.dispose();
    reframedBeliefController.dispose();
    smallStepsController.dispose();
    shortTermGoalController.dispose();
    rewardController.dispose();
    selfReflectionController.dispose();
    feelingChangesController.dispose();
    super.onClose();
  }

  /// Save worksheet responses to Firestore
  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_avoided_situation': {
          'question': 'Situation I avoided',
          'answer': avoidedSituationController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_excuses': {
          'question': 'What I told myself (excuses or justifications)',
          'answer': excusesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_emotions': {
          'question': 'My emotions at the time',
          'answer': emotionsDuringAvoidanceController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_fears_beliefs': {
          'question': 'Key fears or beliefs',
          'answer': fearsOrBeliefsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_involved_emotions': {
          'question': 'Emotions involved',
          'answer': involvedEmotionsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_negative_belief': {
          'question': 'Negative Belief',
          'answer': negativeBeliefController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_reframed_belief': {
          'question': 'Reframed Belief',
          'answer': reframedBeliefController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q8_small_steps': {
          'question': 'Small steps I can take',
          'answer': smallStepsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q9_short_term_goal': {
          'question': 'Short-term goal (with a deadline)',
          'answer': shortTermGoalController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q10_reward': {
          'question': 'Reward for completing the first step',
          'answer': rewardController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q11_self_reflection': {
          'question': 'What did I learn about myself?',
          'answer': selfReflectionController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q12_feeling_changes': {
          'question': 'How did my feelings change?',
          'answer': feelingChangesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('addressing_avoidance_worksheet_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  /// Load worksheet data from Firestore
  void loadWorksheetData(String userId) async {
    final data = await fetchWorkSheetData('addressing_avoidance_worksheet_responses', userId);
    if (data != null) {
      avoidedSituationController.text = data['q1_avoided_situation']?['answer'] ?? '';
      excusesController.text = data['q2_excuses']?['answer'] ?? '';
      emotionsDuringAvoidanceController.text = data['q3_emotions']?['answer'] ?? '';
      fearsOrBeliefsController.text = data['q4_fears_beliefs']?['answer'] ?? '';
      involvedEmotionsController.text = data['q5_involved_emotions']?['answer'] ?? '';
      negativeBeliefController.text = data['q6_negative_belief']?['answer'] ?? '';
      reframedBeliefController.text = data['q7_reframed_belief']?['answer'] ?? '';
      smallStepsController.text = data['q8_small_steps']?['answer'] ?? '';
      shortTermGoalController.text = data['q9_short_term_goal']?['answer'] ?? '';
      rewardController.text = data['q10_reward']?['answer'] ?? '';
      selfReflectionController.text = data['q11_self_reflection']?['answer'] ?? '';
      feelingChangesController.text = data['q12_feeling_changes']?['answer'] ?? '';
    }
  }
}
