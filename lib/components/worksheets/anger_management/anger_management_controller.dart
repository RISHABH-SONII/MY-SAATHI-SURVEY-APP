import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class AngerManagementController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final worksheetOverview = [
    "Recognize Anger Cues",
    "Practice Urge Surfing",
    "Identify Healthier Outlets",
    "Create a Personal \"Calm Plan\"",
    "Reflect on Outcomes",
  ];

  final practiceUrgeSurfing = [
    "**Pause**: When you feel anger rising, take a moment.",
    "**Observe**: Notice your breath, your body sensations, and thoughts—like waves rising and falling.",
    "**Label**: Silently say, \"This is anger\" or \"I feel the urge to yell.\"",
    "**Surf**: Let the urge crest and subside without acting.",
  ];

  TextEditingController angerCuesController = TextEditingController();
  TextEditingController situationToTryController = TextEditingController();
  TextEditingController remindToPauseController = TextEditingController();
  TextEditingController healthierOutletsController = TextEditingController();
  TextEditingController calmPlanController = TextEditingController();
  TextEditingController feelAngerWaveController = TextEditingController();
  TextEditingController improvementsChallengesController = TextEditingController();


  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    angerCuesController.dispose();
    situationToTryController.dispose();
    remindToPauseController.dispose();
    healthierOutletsController.dispose();
    calmPlanController.dispose();
    feelAngerWaveController.dispose();
    improvementsChallengesController.dispose();
    super.onClose();
  }


  // Method to save all data to FireStore
  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_anger_cues': {
          'question': 'Anger Cues',
          'answer': angerCuesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_situation_to_try': {
          'question': 'Situation to try this:',
          'answer': situationToTryController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_remind_to_pause': {
          'question': 'How I\'ll remind myself to pause:',
          'answer': remindToPauseController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_healthier_outlets': {
          'question': 'List constructive ways to release or channel anger',
          'answer': healthierOutletsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_calm_plan': {
          'question': 'What steps will you take the next time anger arises?',
          'answer': calmPlanController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_feel_anger_wave': {
          'question': 'How did it feel to let the anger wave pass?',
          'answer': feelAngerWaveController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_improvements_challenges': {
          'question': 'Any improvements or challenges noticed?',
          'answer': improvementsChallengesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };
      await saveWorkSheetData('anger_management_worksheet_responses',data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  void loadWorksheetData(String userId) async {
    if (userId == null) {
      return;
    }
    final data = await fetchWorkSheetData('anger_management_worksheet_responses',userId);
    if (data != null) {
      angerCuesController.text = data['q1_anger_cues']?['answer'] ?? '';
      situationToTryController.text = data['q2_situation_to_try']?['answer'] ?? '';
      remindToPauseController.text = data['q3_remind_to_pause']?['answer'] ?? '';
      healthierOutletsController.text = data['q4_healthier_outlets']?['answer'] ?? '';
      calmPlanController.text = data['q5_calm_plan']?['answer'] ?? '';
      feelAngerWaveController.text = data['q6_feel_anger_wave']?['answer'] ?? '';
      improvementsChallengesController.text =
          data['q7_improvements_challenges']?['answer'] ?? '';
    }
  }
}