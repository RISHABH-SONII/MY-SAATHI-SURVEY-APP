import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class CategoryDescriptionController extends GetxController {
  String? mainDescription;
  String? screenQuestion;
  TextEditingController answer1 = TextEditingController();

  // String answer1 = "";

  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();

  // late DocumentReference? activityDocRef;

  @override
  void onInit() {
    super.onInit();
    mainDescription = Uri.decodeComponent(Get.arguments);
    screenQuestion = "In $mainDescription your specific values";
    if (userId != null) {
      loadWorksheetData(userId!);
    }
    print("mainDescription : $mainDescription");
  }

  @override
  void onClose() {
    if (userId != null) {
      reset();
    }
    super.onClose();
  }

  void reset() {
    mainDescription = null;
    screenQuestion = null;
    answer1.clear();
    // selectedCommonOptions.clear();
  }

  Future<void> saveDataToFireStore() async {
    try {
      final data = {
        // Section A data
        '$mainDescription': {
          'question': screenQuestion,
          'answer': answer1.text,
          'timestamp': FieldValue.serverTimestamp(),
        },
      };

      // await saveCategoryDescriptionData(
      //     '${mainDescription?.toLowerCase()}_specific_values', data);
      await saveCategoryDescriptionData(
          '${sanitizeKey(mainDescription!)}_specific_values', data);
      showSnackbar('Success', 'Data saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save data: $e');
    }
  }

  String sanitizeKey(String categoryName) {
    return categoryName.toLowerCase().replaceAll('/', '_').replaceAll(' ', '_');
  }


  Map<String, String> valueAreaDescriptions = {
    "Family Relationships":
    " Encompasses the bonds and support you desire with relatives, building trust, closeness, and a sense of belonging at home. \n\nFor example, you might ask yourself: “What kind of atmosphere do I want at home—supportive, fun, understanding?” and “How do I hope my family and I can show up for each other when things get tough?”",
    "Intimate Relationships":
    " Concerns the partner you aspire to be and the quality of romance you want, focusing on closeness, mutual understanding, and a fulfilling emotional bond. \n\nFor example, you might ask yourself: “What kind of partner do I want to be—supportive, affectionate, honest?” and “How would I like us to grow together and support each other’s goals?”",
    "Friendships/Social Relationships":
    " Captures how you want to be as a friend, the networks you keep, and the trust, fun, and support you share. \n\nFor example, you might ask yourself: “What sort of friend do I want to be—loyal, fun, a good listener?” and “Is there a way I can strengthen or improve at least one friendship I already have?”",
    "Mental/Emotional Health":
    " Centers on what helps you stay psychologically balanced and handle stress, addressing concerns, nurturing resilience, and safeguarding your well-being. \n\nFor example, you might ask yourself: “What helps me keep my mind balanced—like journaling, therapy, or short mindfulness breaks?” and “Which personal issues or stresses do I want to manage or heal to feel more at peace?”",
    "Physical Well-Being":
    " Focuses on how you want to care for your body and see yourself physically, aiming to feel healthy, confident, and comfortable in daily life. \n\nFor example, you might ask yourself: “What’s one way I’d like to care for my body each day—like a walk, stretching, or better sleep?” and “How do I want to feel physically in my daily life (energized, relaxed, strong)?”",
    "Citizenship/Community":
    " Reflects the environment or society you’d like to be part of and contribute to, whether by giving back, being involved, or shaping a community you believe in. \n\nFor example, you might ask yourself: “What’s one small step I’d like to take to contribute to my local community (e.g., volunteering, being more eco-friendly)?” and “How do I imagine being part of a bigger cause that matters to me?”",
    "Spirituality":
    " Reflects any connection with God, nature, or personal spiritual practice, aiming for meaning, faith, or a deeper sense of purpose beyond the everyday. \n\nFor example, you might ask yourself: “What does having a spiritual or reflective life mean to me personally—inner peace, connection, or reverence for nature?” and “How do I want to relate to God, nature, or something bigger than myself?”",
    "Education/Training/Personal Growth":
    " Covers how you’d like to grow intellectually or build skills, encompassing formal classes or self-driven exploration. \n\nFor example, you might ask yourself: “Which skills or knowledge do I want to develop more—professionally or just out of curiosity?” and “What area of learning excites me or could help me grow in a way I care about?”",
    "Employment/Career":
    "Deals with the kind of work you find valuable and meaningful, focusing on career development, satisfaction, and contributing your strengths. \n\nFor example, you might ask yourself: “What kind of work feels purposeful to me—aligning with my values or interests?” and “How would I like my career to progress so I feel engaged and fulfilled?”",
    // "Hobbies/Recreation":" Focuses on how you enjoy downtime and pursue leisure interests that bring fun, relaxation, and personal enrichment. For example, you might ask yourself: “What do I really enjoy doing for fun or relaxation—something that sparks joy or curiosity?” and “Are there old or new interests I’d love to pursue more deeply?”",
  };
  Map<String, List<Map<String, String>>> commonOptions = {
    "Family Relationships": [
      {"bold": "Stay in touch", "light": "(calls, texts, visits)"},
      {"bold": "Improve communication", "light": "(updates, honest chats)"},
      {"bold": "Help siblings/parents", "light": "(chores, errands)"},
      {"bold": "Keep a healthy routine", "light": "(meals, shared activities)"},
    ],
    "Intimate Relationships": [
      {"bold": "Create a trusting bond", "light": "(openly share feelings)"},
      {"bold": "Spend meaningful time", "light": "(study dates, hangouts)"},
      {
        "bold": "Show appreciation",
        "light": "(small gestures, thank-you notes)"
      },
      {
        "bold": "Balance couple time with school",
        "light": "(short breaks together)"
      },
    ],
    "Friendships/Social Relationships": [
      {"bold": "Make new friends", "light": "(join clubs, events)"},
      {"bold": "Stay connected", "light": "(weekly chats, gaming nights)"},
      {"bold": "Be encouraging", "light": "(celebrate wins, listen actively)"},
      {
        "bold": "Try new social experiences",
        "light": "(study groups, volunteering)"
      },
    ],
    "Mental/Emotional Health": [
      {
        "bold": "Practice self-care",
        "light": "(mindfulness breaks, counseling)"
      },
      {
        "bold": "Find fun hobbies",
        "light": "(crafts, journaling, campus fitness)"
      },
      {"bold": "Challenge negative thinking", "light": "(journals, therapy)"},
      {
        "bold": "Make time to relax",
        "light": "(music, naps) while staying active"
      },
    ],
    "Physical Well-Being": [
      {"bold": "Live in a safe environment", "light": "(dorm routine)"},
      {"bold": "Stay active", "light": "(walks, mini-workouts, sports)"},
      {
        "bold": "Eat nutritious meals",
        "light": "(healthy snacks, balanced choices)"
      },
      {
        "bold": "Get enough rest",
        "light": "(consistent bedtime, limit all-nighters)"
      },
    ],
    "Citizenship/Community": [
      {
        "bold": "Contribute to campus life",
        "light": "(volunteer, peer mentoring)"
      },
      {"bold": "Help people in need", "light": "(tutoring, service projects)"},
      {
        "bold": "Support positive change",
        "light": "(student initiatives, councils)"
      },
      {
        "bold": "Collaborate on events",
        "light": "(fairs, awareness campaigns)"
      },
    ],
    "Spirituality": [
      {
        "bold": "Follow traditions/customs",
        "light": "(worship, spiritual groups)"
      },
      {"bold": "Live by core principles", "light": "(kindness, integrity)"},
      {
        "bold": "Spend time in nature/reflection",
        "light": "(walks, meditation)"
      },
      {"bold": "Find deeper meaning", "light": "(prayer, journaling)"},
    ],
    "Education/Training/Personal Growth": [
      {
        "bold": "Join meaningful campus activities",
        "light": "(clubs, leadership)"
      },
      {"bold": "Try new things", "light": "(study abroad, electives)"},
      {"bold": "Learn beyond your major", "light": "(workshops, seminars)"},
      {"bold": "Push comfort zones", "light": "(public speaking, new sports)"},
    ],
    "Employment/Career": [
      {"bold": "Seek part-time/campus jobs", "light": "(library, tutoring)"},
      {
        "bold": "Develop professional skills",
        "light": "(internships, leadership)"
      },
      {"bold": "Balance work/studies", "light": "(time management)"},
      {
        "bold": "Aim for growth",
        "light": "(take on responsibilities, find mentors)"
      },
    ]
  };

  void loadWorksheetData(String userId) async {
    if (userId == null) {
      return;
    }
    final sanitizedKey = sanitizeKey(mainDescription!);
    final data = await fetchCategoryDescriptionData(
        '${sanitizedKey}_specific_values', userId);
    if (data != null) {
      answer1.text = data['$mainDescription']?['answer'] ?? '';
    }
  }
}
    // var selectedCommonOptions = <DropdownItem<String>>[].obs;

    // List<DropdownItem<String>> get dropDownCommonOption {
    //   if (mainDescription == null ||
    //       !commonOptions.containsKey(mainDescription)) {
    //     return [];
    //   }
    //
    //   return commonOptions[mainDescription]!.map((option) {
    //     String boldText = option["bold"] ?? "";
    //     String lightText = option["light"] ?? "";
    //
    //     return DropdownItem(
    //       value: boldText,
    //       label: "$boldText - $lightText",
    //     );
    //   }).toList();
    // }

    // void updateSelectedCommonOptions(List<String> selectedValues) {
    //   selectedCommonOptions.value = selectedValues.map((value) {
    //     final dropdownItem = dropDownCommonOption.firstWhere(
    //       (item) => item.label == value,
    //       orElse: () => DropdownItem(value: value, label: value),
    //     );
    //     return DropdownItem(
    //         value: dropdownItem.value,
    //         label: dropdownItem.value); // Show short name in chips
    //   }).toList();
    // }
