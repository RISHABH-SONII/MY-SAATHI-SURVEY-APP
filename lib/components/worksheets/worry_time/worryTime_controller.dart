import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class WorryTimeController extends GetxController {
  final userId = FirebaseAuth.instance.currentUser?.uid;
  RxList<Map<String, dynamic>> worries = <Map<String, dynamic>>[
    {'worry': '', 'actionable': 'Yes / No', 'nextStep': ''},
    {'worry': '', 'actionable': 'Yes / No', 'nextStep': ''},
    {'worry': '', 'actionable': 'Yes / No', 'nextStep': ''},
  ].obs;

  TextEditingController worryTimeController = TextEditingController();
  TextEditingController worryPlaceController = TextEditingController();
  TextEditingController noteWorriesController = TextEditingController();
  TextEditingController reflectionController = TextEditingController();


  List<TextEditingController> worryControllers = [];
  List<TextEditingController> nextStepControllers = [];
  RxString worryDifficulty = ''.obs;


  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);

    }
  }

  @override
  void onClose() {
    worryTimeController.dispose();
    worryPlaceController.dispose();
    noteWorriesController.dispose();
    reflectionController.dispose();
    super.onClose();
  }

  void _initializeControllers() {
    worryControllers = [];
    nextStepControllers = [];

    for (var worry in worries) {
      worryControllers.add(TextEditingController(text: worry['worry'] ?? ''));
      nextStepControllers.add(TextEditingController(text: worry['nextStep'] ?? ''));
    }
  }

  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'step1_worry_time': {
          'question': 'My chosen worry time',
          'answer': worryTimeController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'step1_worry_place': {
          'question': 'My designated worry place',
          'answer': worryPlaceController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'step2_note_worries': {
          'question': 'Worries noted during the day',
          'answer': noteWorriesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'step3_delay_the_worry': {
          'question': 'How did it feel to delay your worries?',
          'answer': worryDifficulty.value,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'step4_worry_table': {
          'question': 'Worry Table Entries',
          'answer': worries
              .map((w) => {
                    'worry': w['worry'],
                    'actionable': w['actionable'],
                    'nextStep': w['nextStep'],
                  })
              .toList(),
          'timestamp': FieldValue.serverTimestamp(),
        },
        'step5_reflection': {
          'question': 'Reflection after worry session',
          'answer': reflectionController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('worry_time_worksheet_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data');
    }
  }

  void loadWorksheetData(String userId) async {
    final data =
        await fetchWorkSheetData('worry_time_worksheet_responses', userId);
    if (data != null) {
      worryTimeController.text = data['step1_worry_time']?['answer'] ?? '';
      worryPlaceController.text = data['step1_worry_place']?['answer'] ?? '';
      noteWorriesController.text = data['step2_note_worries']?['answer'] ?? '';
      reflectionController.text = data['step5_reflection']?['answer'] ?? '';
      worryDifficulty.value = data['step3_delay_the_worry']?['answer'] ?? '';
      if (data['step4_worry_table'] != null &&
          data['step4_worry_table']['answer'] is List) {
        worries.value = List<Map<String, dynamic>>.from(
          data['step4_worry_table']['answer'],
        );
        worries.refresh();
        _initializeControllers();
      }
    }
  }
}
