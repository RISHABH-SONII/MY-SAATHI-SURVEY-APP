import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class SelfAffirmationController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;

  final worksheetOverview = [
    "Identify Negative Self-Talk",
    "Craft Affirmations",
    "Practice Consistently",
    "Observe Changes",
    "Reinforce Success",
  ];

  // Text controllers for each section
  TextEditingController negativeSelfTalkController = TextEditingController();

  TextEditingController negativeThoughtController1 = TextEditingController();
  TextEditingController negativeThoughtController2 = TextEditingController();
  TextEditingController negativeThoughtController3 = TextEditingController();
  TextEditingController positiveAffirmationController1 = TextEditingController();
  TextEditingController positiveAffirmationController2 = TextEditingController();
  TextEditingController positiveAffirmationController3 = TextEditingController();

  TextEditingController planController = TextEditingController();

  TextEditingController feelingDuringAffirmationController = TextEditingController();
  TextEditingController selfConfidenceShiftController = TextEditingController();

  TextEditingController biggestImpactAffirmationController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    negativeSelfTalkController.dispose();
    negativeThoughtController1.dispose();
    negativeThoughtController2.dispose();
    negativeThoughtController3.dispose();
    positiveAffirmationController1.dispose();
    positiveAffirmationController2.dispose();
    positiveAffirmationController3.dispose();
    planController.dispose();
    feelingDuringAffirmationController.dispose();
    selfConfidenceShiftController.dispose();
    biggestImpactAffirmationController.dispose();
    super.onClose();
  }

  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_negative_self_talk': {
          'question': 'List 2–3 critical thoughts you have about yourself.',
          'answer': negativeSelfTalkController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_negative_thought': {
          'question': 'Negative Thought',
          'answer1': negativeThoughtController1.text,
          'answer2': negativeThoughtController1.text,
          'answer3': negativeThoughtController3.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_positive_affirmation': {
          'question': 'Positive Affirmation',
          'answer1': positiveAffirmationController1.text,
          'answer2': positiveAffirmationController2.text,
          'answer3': positiveAffirmationController3.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_plan': {
          'question': 'My plan for when to repeat affirmations',
          'answer': planController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_feeling_during_affirmation': {
          'question': 'How do I feel when I say my affirmations?',
          'answer': feelingDuringAffirmationController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_self_confidence_shift': {
          'question': 'Any shifts in my self-confidence?',
          'answer': selfConfidenceShiftController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_biggest_impact_affirmation': {
          'question': 'Which affirmation had the biggest impact? Why?',
          'answer': biggestImpactAffirmationController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('self_affirmation_worksheet_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  void loadWorksheetData(String userId) async {
    final data = await fetchWorkSheetData('self_affirmation_worksheet_responses', userId);
    if (data != null) {
      negativeSelfTalkController.text = data['q1_negative_self_talk']?['answer'] ?? '';
      negativeThoughtController1.text = data['q2_negative_thought']?['answer1'] ?? '';
      negativeThoughtController2.text = data['q2_negative_thought']?['answer2'] ?? '';
      negativeThoughtController3.text = data['q2_negative_thought']?['answer3'] ?? '';
      positiveAffirmationController1.text = data['q3_positive_affirmation']?['answer1'] ?? '';
      positiveAffirmationController2.text = data['q3_positive_affirmation']?['answer2'] ?? '';
      positiveAffirmationController3.text = data['q3_positive_affirmation']?['answer3'] ?? '';
      planController.text = data['q4_plan']?['answer'] ?? '';
      feelingDuringAffirmationController.text = data['q5_feeling_during_affirmation']?['answer'] ?? '';
      selfConfidenceShiftController.text = data['q6_self_confidence_shift']?['answer'] ?? '';
      biggestImpactAffirmationController.text = data['q7_biggest_impact_affirmation']?['answer'] ?? '';
    }
  }
}
