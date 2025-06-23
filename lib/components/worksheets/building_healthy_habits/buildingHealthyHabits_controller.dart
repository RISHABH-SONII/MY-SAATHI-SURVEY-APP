import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class BuildingHealthyHabitsController extends GetxController{
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final worksheetOverview = [
    "Assess Current Habits",
    "Set Specific Goals",
    "Plan Your Routine",
    "Implement Tracking",
    "Adjust and Celebrate",
  ];

  List<Map<String,String>> stepBExamples = [
    {"bold": "Sleep:", "light": "For the next four weeks, I will be in bed by 11p.m. and up by 7a.m. at least five nights each week to secure eight hours of sleep.\n"},
    {"bold": "Nutrition:", "light": "For the next 30 days, I will eat a salad bowl at both lunch and dinner every weekday to raise my vitamins and fiber.\n"},
    {"bold": "Exercise:", "light": "Over the coming six weeks, I will take a 30 minute brisk walk on four days per week (tracking with app) to improve cardiovascular fitness."},
  ];
  // Text editing controllers
  final sleepHoursController = TextEditingController();
  final nutritionMealsController = TextEditingController();
  final exerciseFrequencyController = TextEditingController();
  final improveAreaController = TextEditingController();
  final goalController = TextEditingController();
  final whyMattersController = TextEditingController();
  final routineController = TextEditingController();
  final trackingMethodController = TextEditingController();
  final trackingFrequencyController = TextEditingController();
  final challengesController = TextEditingController();
  final celebrateWinsController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    sleepHoursController.dispose();
    nutritionMealsController.dispose();
    exerciseFrequencyController.dispose();
    improveAreaController.dispose();
    goalController.dispose();
    whyMattersController.dispose();
    routineController.dispose();
    trackingMethodController.dispose();
    trackingFrequencyController.dispose();
    challengesController.dispose();
    celebrateWinsController.dispose();
    super.onClose();
  }


  // Method to save all data to FireStore
  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_sleep_hours': {
          'question': 'Average hours per night',
          'answer': sleepHoursController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_nutrition_meal': {
          'question': 'Typical meals or snacks:',
          'answer': nutritionMealsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_exercise_frequency': {
          'question': 'Frequency or type',
          'answer': exerciseFrequencyController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_improve_area': {
          'question': 'What\'s one area you want to improve first',
          'answer': improveAreaController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_goal': {
          'question': 'Goal',
          'answer': goalController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q6_why_matters': {
          'question': 'Why it matters',
          'answer': whyMattersController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_routine': {
          'question': 'My routine',
          'answer': routineController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q8_tracking_method': {
          'question': 'Tracking Method',
          'answer': trackingMethodController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q9_tracking_frequency': {
          'question': 'Frequency',
          'answer': trackingFrequencyController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q10_challenges': {
          'question': 'What challenges might arise',
          'answer': challengesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q11_celebrate_wins': {
          'question': 'How I\'ll celebrate small wins',
          'answer': celebrateWinsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };
      await saveWorkSheetData('building_healthy_habits_worksheet_responses',data);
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
    final data = await fetchWorkSheetData('building_healthy_habits_worksheet_responses',userId);
    if (data != null) {
    sleepHoursController.text = data['q1_sleep_hours']?['answer'] ?? '';
    nutritionMealsController.text = data['q2_nutrition_meal']?['answer'] ?? '';
    exerciseFrequencyController.text = data['q3_exercise_frequency']?['answer'] ?? '';
    improveAreaController.text = data['q4_improve_area']?['answer'] ?? '';
    goalController.text = data['q5_goal']?['answer'] ?? '';
    whyMattersController.text = data['q6_why_matters']?['answer'] ?? '';
    routineController.text = data['q7_routine']?['answer'] ?? '';
    trackingMethodController.text = data['q8_tracking_method']?['answer'] ?? '';
    trackingFrequencyController.text = data['q9_tracking_frequency']?['answer'] ?? '';
    challengesController.text = data['q10_challenges']?['answer'] ?? '';
    celebrateWinsController.text = data['q11_celebrate_wins']?['answer'] ?? '';
    }
  }
}