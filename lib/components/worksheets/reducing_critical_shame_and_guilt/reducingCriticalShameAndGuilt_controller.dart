import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class ReducingCriticalShameAndGuiltController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;

  final worksheetOverview = [
    "Differentiate Between Guilt and Shame",
    "Identify Triggers and Thought Patterns",
    "Practice Self-Compassion",
    // "Develop Corrective Actions",
    "Monitor and Reflect",
  ];

  RxString cStepYesNo = ''.obs;


  // TextEditingControllers
  final guiltExampleController = TextEditingController();
  final shameExampleController = TextEditingController();
  final triggersController1 = TextEditingController();
  final triggersController2 = TextEditingController();
  final thoughtsController1 = TextEditingController();
  final thoughtsController2 = TextEditingController();
  final selfCompassionController1 = TextEditingController();
  final selfCompassionController2 = TextEditingController();
  final selfCompassionController3 = TextEditingController();
  // final actionPlanController = TextEditingController();
  final selfCompassionFeelingsController = TextEditingController();
  final changeInGuiltShameController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    cStepYesNo.value = "";
    guiltExampleController.dispose();
    shameExampleController.dispose();
    triggersController1.dispose();
    triggersController2.dispose();
    thoughtsController1.dispose();
    thoughtsController2.dispose();
    selfCompassionController1.dispose();
    selfCompassionController2.dispose();
    selfCompassionController3.dispose();
    // actionPlanController.dispose();
    selfCompassionFeelingsController.dispose();
    changeInGuiltShameController.dispose();
    super.onClose();
  }

  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        'q1_guilt_example': {
          'question': 'Guilt Example',
          'answer': guiltExampleController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q2_shame_example': {
          'question': 'Shame Example',
          'answer': shameExampleController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q3_triggers': {
          'question': 'Situations/Triggers',
          'answer1': triggersController1.text,
          'answer2': triggersController2.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q4_thoughts': {
          'question': 'Typical thoughts',
          'answer1': thoughtsController1.text,
          'answer2': thoughtsController2.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q5_self_compassion': {
          'question1': 'Reality check: Was a value or rule truly broken?',
          'question2': 'Balanced statement: Something like- “I regret something I did, and I can repair it by doing XYZ.”',
          'question3': 'Reframe the “I am…” label into a behaviour or state: Instead of “I am worthless/ashamed/broken” etc.,  say - “I experienced _____, that is making me feel ashamed”',
          'question4': 'Kind phrase to self (talk as you would to a friend):',
          'answer1': cStepYesNo.value,
          'answer2': selfCompassionController1.text,
          'answer3': selfCompassionController2.text,
          'answer4': selfCompassionController3.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        // 'q6_action_plan': {
        //   'question': 'Action Plan',
        //   'answer': actionPlanController.text,
        //   'timestamp': FieldValue.serverTimestamp(),
        // },
        'q6_self_compassion_feelings': {
          'question': 'How does practicing self-compassion feel?',
          'answer': selfCompassionFeelingsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'q7_changes_in_shame_guilt': {
          'question': 'Changes in shame/guilt levels',
          'answer': changeInGuiltShameController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };
      await saveWorkSheetData('reducing_critical_shame_and_guilt_responses', data);
      Get.offNamed(Routes.dashBoardScreen);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  void loadWorksheetData(String userId) async {
    final data = await fetchWorkSheetData('reducing_critical_shame_and_guilt_responses', userId);
    if (data != null) {
      guiltExampleController.text = data['q1_guilt_example']?['answer'] ?? '';
      shameExampleController.text = data['q2_shame_example']?['answer'] ?? '';

      triggersController1.text = data['q3_triggers']?['answer1'] ?? '';
      triggersController2.text = data['q3_triggers']?['answer2'] ?? '';

      thoughtsController1.text = data['q4_thoughts']?['answer1'] ?? '';
      thoughtsController2.text = data['q4_thoughts']?['answer2'] ?? '';

      cStepYesNo.value = data['q5_self_compassion']?['answer1'] ?? '';
      selfCompassionController1.text = data['q5_self_compassion']?['answer2'] ?? '';
      selfCompassionController2.text = data['q5_self_compassion']?['answer3'] ?? '';
      selfCompassionController3.text = data['q5_self_compassion']?['answer4'] ?? '';
      // actionPlanController.text = data['q6_action_plan']?['answer'] ?? '';
      selfCompassionFeelingsController.text = data['q6_self_compassion_feelings']?['answer'] ?? '';
      changeInGuiltShameController.text = data['q7_changes_in_shame_guilt']?['answer'] ?? '';
    }
  }
}
