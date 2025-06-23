import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';

class T2m3s5Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  String screenQuestion =
      "Below are some of the common areas of life that people value and may lead to goal-directed activity. Right now, choose the most 3 important to you and write some specific values down.";

  Map<String, String?> answer1 = {};
  Map<String, String?> answer2 = {};
  Map<String, String?> answer3 = {};

  List<String> activeButtonList = [];
  String selectedCategories = "";
  final List<String> categories = [
    "Physical Well-Being",
    "Family Relationships",
    "Citizenship/Community",
    "Intimate Relationships",
    "Mental/Emotional Health",
    "Friendships/Social Relationships",
    "Spirituality",
    "Education/Training/Personal Growth",
    "Employment/Career",
  ];
  var isActiveList = List.generate(10, (index) => false.obs).obs;
  var selectionLimit = 0.obs;

  void toggleSelection(int index) async {
    if (categories[index] == answer1['categoryName']) {
      answer1 = {};
    } else if (categories[index] == answer2['categoryName']) {
      answer2 = {};
    } else if (categories[index] == answer3['categoryName']) {
      answer3 = {};
    }

    if (selectionLimit.value < 3 || isActiveList[index].value) {
      isActiveList[index].value = !isActiveList[index].value;
      if (isActiveList[index].value) {
        activeButtonList.add(categories[index]);
        selectedCategories = activeButtonList.join(',');
      } else {
        activeButtonList.remove(categories[index]);
      }
      selectionLimit.value += isActiveList[index].value ? 1 : -1;
      if (isActiveList[index].value == true) {
        final resultValue = await Get.toNamed(
          Routes.categoryDescriptionPage,
          arguments: Uri.encodeComponent(categories[index]),
        );
        // final resultValue = await Get.toNamed(Routes.categoryDescriptionPage,
        //     arguments: categories[index]);
        print("result value Type :${resultValue.runtimeType}");
        if (answer1.isEmpty) {
          answer1 = resultValue;
        } else if (answer2.isEmpty) {
          answer2 = resultValue;
        } else {
          answer3 = resultValue;
        }
      }
    }
  }

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-2", "module-3", "screen-5")
          .then((ref) {
        activityDocRef = ref;
      });
      loadSelections(userId!);
    }
  }

  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      Map<int, String> questionMap = {};
      Map<int, String> answerMap = {};

      List<Map<String, String?>> allAnswers = [
        answer1,
        answer2,
        answer3,
      ];

      int index = 1;
      for (var answer in allAnswers) {
        if (answer.isNotEmpty) {
          questionMap[index] = answer['question'] ?? '';
          answerMap[index] = answer['answer'] ?? '';
          index++;
        }
      }
      screenTimeService.logScreenExit(
        activityDocRef: activityDocRef!,
        singleQuestion: screenQuestion,
        singleAnswer: selectedCategories,
        questions: questionMap,
        answers: answerMap,
      );
    }
    super.onClose();
  }

  Future<void> loadSelections(String userId) async {
    final data = await loadPreviousSelections("SelectionsT2M3S5", userId);
    if (data != null) {
      final selected = data['entered_answer'] as String?;
      if (selected != null && selected.isNotEmpty) {
        final selectedList = selected.split(',');

        for (var i = 0; i < categories.length; i++) {
          if (selectedList.contains(categories[i])) {
            isActiveList[i].value = true;
            activeButtonList.add(categories[i]);
          }
        }

        selectedCategories = selectedList.join(',');

        final answers = data['answers'] as Map<String, dynamic>?;

        if (answers != null) {
          answer1 = {
            'categoryName': selectedList[0],
            'question': data['questions']?['1'],
            'answer': answers['1'],
          };
          if (selectedList.length > 1) {
            answer2 = {
              'categoryName': selectedList[1],
              'question': data['questions']?['2'],
              'answer': answers['2'],
            };
          }
          if (selectedList.length > 2) {
            answer3 = {
              'categoryName': selectedList[2],
              'question': data['questions']?['3'],
              'answer': answers['3'],
            };
          }
          selectionLimit.value = selectedList.length;
        }
      }
    }
  }
}
