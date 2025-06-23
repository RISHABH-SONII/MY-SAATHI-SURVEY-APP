import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class BuildingResilienceController extends GetxController{
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final challengeController = TextEditingController();
  final overcomeController = TextEditingController();
  final learnedController = TextEditingController();
  final currentStrengthsController = TextEditingController();
  final personalReframeController = TextEditingController();
  final copingToolkitController = TextEditingController();
  final helpfulStrategiesController = TextEditingController();
  final keepDoingController = TextEditingController();
  final worksheetOverview = [
    "Identify Past Resilience",
    "Recognize Current Strengths",
    "Reframe Challenges",
    "Develop a Coping Toolkit",
    "Review Personal Growth",
  ];
  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    super.onClose();
    challengeController.dispose();
    overcomeController.dispose();
    learnedController.dispose();
    currentStrengthsController.dispose();
    personalReframeController.dispose();
    copingToolkitController.dispose();
    helpfulStrategiesController.dispose();
    keepDoingController.dispose();
  }

  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_challenge': {
          'question': 'Challenge faced',
          'answer': challengeController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_overcome': {
          'question': 'How I overcame it',
          'answer': overcomeController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_learned': {
          'question': 'What I learned',
          'answer': learnedController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_strengths': {
          'question': 'Current strengths',
          'answer': currentStrengthsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_reframe': {
          'question': 'Personal reframe of challenges',
          'answer': personalReframeController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_toolkit': {
          'question': 'My coping toolkit',
          'answer': copingToolkitController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_strategies_helped': {
          'question': 'Strategies that helped most',
          'answer': helpfulStrategiesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q8_continue': {
          'question': 'What I’ll continue doing',
          'answer': keepDoingController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('building_resilience_worksheet_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  Future<void> loadWorksheetData(String userId) async {
    if (userId == null) {
      return;
    }
    final data = await fetchWorkSheetData('building_resilience_worksheet_responses', userId);
    if (data != null) {
      challengeController.text = data['q1_challenge']?['answer'] ?? '';
      overcomeController.text = data['q2_overcome']?['answer'] ?? '';
      learnedController.text = data['q3_learned']?['answer'] ?? '';
      currentStrengthsController.text = data['q4_strengths']?['answer'] ?? '';
      personalReframeController.text = data['q5_reframe']?['answer'] ?? '';
      copingToolkitController.text = data['q6_toolkit']?['answer'] ?? '';
      helpfulStrategiesController.text = data['q7_strategies_helped']?['answer'] ?? '';
      keepDoingController.text = data['q8_continue']?['answer'] ?? '';
    }
  }
}