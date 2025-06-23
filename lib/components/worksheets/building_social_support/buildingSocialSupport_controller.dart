import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class BuildingSocialSupportController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;

  final worksheetOverview = [
    "Reflect on Existing Relationships",
    "Identify Gaps or Needs",
    "Reach Out and Engage",
    "Offer Support to Others",
    "Maintain and Strengthen Connections",
  ];

  // TextEditingControllers for each section
  TextEditingController existingRelationshipsController = TextEditingController();
  TextEditingController unmetNeedsController = TextEditingController();
  TextEditingController reachOutController = TextEditingController();
  TextEditingController offerSupportController = TextEditingController();
  TextEditingController strengthenConnectionsController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    existingRelationshipsController.dispose();
    unmetNeedsController.dispose();
    reachOutController.dispose();
    offerSupportController.dispose();
    strengthenConnectionsController.dispose();
    super.onClose();
  }

  // Method to save worksheet responses
  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_existing_relationships': {
          'question': 'List people or groups that currently support you',
          'answer': existingRelationshipsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_unmet_needs': {
          'question': 'My unmet needs',
          'answer': unmetNeedsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_reach_out': {
          'question': 'Ways to meet new people or strengthen existing connections',
          'answer': reachOutController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_offer_support': {
          'question': 'Practical or emotional help I can offer',
          'answer': offerSupportController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_strengthen_connections': {
          'question': 'Plan for weekly or monthly check-ins',
          'answer': strengthenConnectionsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('building_social_support_worksheet_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  // Method to fetch previously saved worksheet responses
  void loadWorksheetData(String userId) async {
    final data = await fetchWorkSheetData('building_social_support_worksheet_responses', userId);
    if (data != null) {
      existingRelationshipsController.text =
          data['q1_existing_relationships']?['answer'] ?? '';
      unmetNeedsController.text =
          data['q2_unmet_needs']?['answer'] ?? '';
      reachOutController.text =
          data['q3_reach_out']?['answer'] ?? '';
      offerSupportController.text =
          data['q4_offer_support']?['answer'] ?? '';
      strengthenConnectionsController.text =
          data['q5_strengthen_connections']?['answer'] ?? '';
    }
  }
}
