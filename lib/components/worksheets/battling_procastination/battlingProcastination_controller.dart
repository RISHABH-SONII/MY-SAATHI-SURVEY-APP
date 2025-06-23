import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class BattlingProcastinationController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final worksheetOverview = [
    "Recognize Procrastination Signs",
    "Identify and Address Underlying Causes",
    "Plan an Anti-Procrastination Strategy",
    "Implement and Evaluate",
    "Reflect on Progress and Adjust",
  ];

  // Controllers for Section A
  TextEditingController recentProcrastinationController = TextEditingController();
  TextEditingController didInsteadController = TextEditingController();
  TextEditingController feelAfterProcrastinatingController = TextEditingController();

  // Controllers for Section B
  TextEditingController otherCausesController = TextEditingController();
  TextEditingController reasonsApplyController = TextEditingController();
  TextEditingController mainCause1Controller = TextEditingController();
  // TextEditingController strategy1Controller = TextEditingController();
  TextEditingController mainCause2Controller = TextEditingController();
  // TextEditingController strategy2Controller = TextEditingController();
  TextEditingController mainCause3Controller = TextEditingController();
  // TextEditingController strategy3Controller = TextEditingController();

  // Controllers for Section C
  TextEditingController taskController = TextEditingController();
  TextEditingController miniStep1Controller = TextEditingController();
  TextEditingController miniStep2Controller = TextEditingController();
  TextEditingController miniStep3Controller = TextEditingController();
  TextEditingController shortTermGoalController = TextEditingController();
  TextEditingController otherTimeManagementController = TextEditingController();
  TextEditingController implementationPlanController = TextEditingController();
  TextEditingController accountabilityController = TextEditingController();

  // Controllers for Section D
  TextEditingController dateTimeController = TextEditingController();
  TextEditingController taskOrMiniStepController = TextEditingController();
  TextEditingController completedController = TextEditingController();
  TextEditingController notesFeelController = TextEditingController();
  TextEditingController barriersController = TextEditingController();
  TextEditingController successesController = TextEditingController();

  // Controllers for Section E
  TextEditingController strategiesEffectiveController = TextEditingController();
  TextEditingController adjustmentsController = TextEditingController();
  TextEditingController learnedController = TextEditingController();
  TextEditingController maintainMomentumController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      loadWorksheetData(userId!);
    }
  }

  @override
  void onClose() {
    // Dispose all controllers
    recentProcrastinationController.dispose();
    didInsteadController.dispose();
    feelAfterProcrastinatingController.dispose();
    otherCausesController.dispose();
    reasonsApplyController.dispose();
    mainCause1Controller.dispose();
    mainCause2Controller.dispose();
    mainCause3Controller.dispose();
    taskController.dispose();
    miniStep1Controller.dispose();
    miniStep2Controller.dispose();
    miniStep3Controller.dispose();
    shortTermGoalController.dispose();
    otherTimeManagementController.dispose();
    implementationPlanController.dispose();
    accountabilityController.dispose();
    dateTimeController.dispose();
    taskOrMiniStepController.dispose();
    completedController.dispose();
    notesFeelController.dispose();
    barriersController.dispose();
    successesController.dispose();
    strategiesEffectiveController.dispose();
    adjustmentsController.dispose();
    learnedController.dispose();
    maintainMomentumController.dispose();
    super.onClose();
  }

  // Method to save all data to FireStore
  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        // Section A data
        'a1_recent_procrastination': {
          'question': 'List a recent situation where you found yourself procrastinating',
          'answer': recentProcrastinationController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'a2_did_instead': {
          'question': 'What did you do instead?',
          'answer': didInsteadController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'a3_feel_after': {
          'question': 'How did you feel during and after procrastinating?',
          'answer': feelAfterProcrastinatingController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },

        // Section B data
        'b1_other_causes': {
          'question': 'Other causes of procrastination',
          'answer': otherCausesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'b2_reasons_apply': {
          'question': 'How these reasons apply to you',
          'answer': reasonsApplyController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'b3_main_cause_1': {
          'question': 'My Main Cause #1',
          'answer': mainCause1Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'b5_main_cause_2': {
          'question': 'My Main Cause #2',
          'answer': mainCause2Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'b7_main_cause_3': {
          'question': 'My Main Cause #3',
          'answer': mainCause3Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },

        // Section C data
        'c1_task': {
          'question': 'Task',
          'answer': taskController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'c2_mini_step_1': {
          'question': 'Mini-step 1',
          'answer': miniStep1Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'c3_mini_step_2': {
          'question': 'Mini-step 2',
          'answer': miniStep2Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'c4_mini_step_3': {
          'question': 'Mini-step 3',
          'answer': miniStep3Controller.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'c5_short_term_goal': {
          'question': 'My short-term goal',
          'answer': shortTermGoalController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'c6_other_time_management': {
          'question': 'Other time management method',
          'answer': otherTimeManagementController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'c7_implementation_plan': {
          'question': 'Implementation Plan',
          'answer': implementationPlanController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'c8_accountability': {
          'question': 'Accountability Partner or Tool',
          'answer': accountabilityController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },

        // Section D data
        'd1_implementation_log_date/time:': {
          'question': 'Implementation Log Date/Time:',
          'answer': dateTimeController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'd2_implementation_log_task_or_mini_step:': {
          'question': 'Implementation Log Task or Mini-step:',
          'answer': taskOrMiniStepController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'd3_implementation_log_completed?_(Yes/No/Partially):': {
          'question': 'Implementation Log completed?_(Yes/No/Partially):',
          'answer': completedController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'd4_implementation_log_notes_on_how_it_felt:': {
          'question': 'Implementation Log notes_on_how_it_felt:',
          'answer': notesFeelController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'd2_barriers': {
          'question': 'Barriers and how you addressed them',
          'answer': barriersController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'd3_successes': {
          'question': 'Successes - What went well?',
          'answer': successesController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },

        // Section E data
        'e1_strategies_effective': {
          'question': 'Were the strategies effective? Why or why not?',
          'answer': strategiesEffectiveController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'e2_adjustments': {
          'question': 'What will you change or keep the same next time?',
          'answer': adjustmentsController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'e3_learned': {
          'question': 'What did you learn about your procrastination habits?',
          'answer': learnedController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
        'e4_maintain_momentum': {
          'question': 'How can you maintain the positive momentum?',
          'answer': maintainMomentumController.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      await saveWorkSheetData('battling_procrastination_worksheet_responses', data);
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
    final data = await fetchWorkSheetData('battling_procrastination_worksheet_responses', userId);
    if (data != null) {
      // Section A
      recentProcrastinationController.text = data['a1_recent_procrastination']?['answer'] ?? '';
      didInsteadController.text = data['a2_did_instead']?['answer'] ?? '';
      feelAfterProcrastinatingController.text = data['a3_feel_after']?['answer'] ?? '';

      // Section B
      otherCausesController.text = data['b1_other_causes']?['answer'] ?? '';
      reasonsApplyController.text = data['b2_reasons_apply']?['answer'] ?? '';
      mainCause1Controller.text = data['b3_main_cause_1']?['answer'] ?? '';
      mainCause2Controller.text = data['b5_main_cause_2']?['answer'] ?? '';
      mainCause3Controller.text = data['b7_main_cause_3']?['answer'] ?? '';

      // Section C
      taskController.text = data['c1_task']?['answer'] ?? '';
      miniStep1Controller.text = data['c2_mini_step_1']?['answer'] ?? '';
      miniStep2Controller.text = data['c3_mini_step_2']?['answer'] ?? '';
      miniStep3Controller.text = data['c4_mini_step_3']?['answer'] ?? '';
      shortTermGoalController.text = data['c5_short_term_goal']?['answer'] ?? '';
      otherTimeManagementController.text = data['c6_other_time_management']?['answer'] ?? '';
      implementationPlanController.text = data['c7_implementation_plan']?['answer'] ?? '';
      accountabilityController.text = data['c8_accountability']?['answer'] ?? '';

      // Section D
      dateTimeController.text = data['d1_implementation_log_date/time:']?['answer'] ?? '';
      taskOrMiniStepController.text = data['d2_implementation_log_task_or_mini_step:']?['answer'] ?? '';
      completedController.text = data['d3_implementation_log_completed?_(Yes/No/Partially):']?['answer'] ?? '';
      notesFeelController.text = data['d4_implementation_log_notes_on_how_it_felt:']?['answer'] ?? '';
      barriersController.text = data['d2_barriers']?['answer'] ?? '';
      successesController.text = data['d3_successes']?['answer'] ?? '';

      // Section E
      strategiesEffectiveController.text = data['e1_strategies_effective']?['answer'] ?? '';
      adjustmentsController.text = data['e2_adjustments']?['answer'] ?? '';
      learnedController.text = data['e3_learned']?['answer'] ?? '';
      maintainMomentumController.text = data['e4_maintain_momentum']?['answer'] ?? '';
    }
  }
}