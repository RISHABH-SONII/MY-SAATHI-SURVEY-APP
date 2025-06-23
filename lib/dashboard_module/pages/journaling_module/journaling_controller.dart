import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/utils/user_preferences.dart';

class JournalingController extends GetxController{
  List<Map<String, dynamic>> promptList = [];
  var promptDataList = <Map<String, dynamic>>[].obs;
  var todayPrompt = <Map<String, dynamic>>[].obs;
  late RxString selectedPrompt = "".obs;
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  var showLoader = false.obs;
  TextEditingController userPromptEntry = TextEditingController();
  final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

  List<String> randomPrompts = [
    "What moment today made your mood shift unexpectedly, and what do you think sparked it?",
    "Describe your feelings right now using just three adjectives.",
    "Write about one thing that made you smile today and why it mattered.",
    "How did you handle a tough situation today, and what did you learn from it?",
    "Write a short letter to yourself highlighting your strengths and achievements.",
    "Recall a moment when you felt truly at peace—what was happening around you?",
    "Describe the physical sensations you notice in your body when you're stressed.",
    "What small step can you take tomorrow to reduce your anxiety or stress?",
    "Write about one fear that's been on your mind lately and explore its roots.",
    "How do you practice self-care, and what does it look like for you right now?",
    "List a small win you achieved today, no matter how minor it seems.",
    "Describe a relationship that makes you feel supported and explain why.",
    "What does 'calm' feel like to you? Try to describe it in detail.",
    "List three things you're grateful for today and why they matter.",
    "How do you feel about the pace of your life right now?",
    "Write about a moment of vulnerability—what did it teach you about yourself?",
    "What strategies do you use to deal with negative thoughts when they arise?",
    "Describe a self-care activity you enjoyed this week and its impact on your mood.",
    "Write about a challenge you overcame and the steps you took to conquer it.",
    "How do you nurture your mental health on a daily basis?",
    "Which emotion do you wish to experience more often, and why does it appeal to you?",
    "Write a note to your anxiety, asking what it needs from you right now.",
    "What boundaries can you set to protect your energy and well-being?",
    "Reflect on a mistake you made—what did it teach you about growth and resilience?",
    "How do you define self-love in your own words?",
    "Write about a conversation where you felt truly heard—what made it stand out?",
    "Identify a personal strength that helped you get through a hard day.",
    "Describe your ideal day filled with relaxation and peace.",
    "What does 'letting go' mean to you, and how can you practice it in your life?",
    "Write about a past event that you've come to accept, and reflect on how it has shaped who you are today.",
  ];

  Future<void> getRandomPrompts() async {
    final savedDate = await UserPref().getPromptDate();
    final savedPrompt = await UserPref().getPrompt();

    if (savedDate == today && savedPrompt != null && savedPrompt != 'null') {
      selectedPrompt.value = savedPrompt;
    } else {
      final List<String> randomTip = randomPrompts.toList()..shuffle();
      final String selectedTip = randomTip.first;
      await UserPref().setPrompt(selectedTip);
      await UserPref().setPromptDate(today);
      selectedPrompt.value = selectedTip;
    }
  }

  void saveToFireStore() async{
    if (userPromptEntry.text.trim().isEmpty) {
      showSnackbar('Oops!', 'Please enter a response.');
      return;
    }
    showLoader.value = true;
    try {
      final data = {
          'prompt_question': selectedPrompt.value,
          'prompt_answer': userPromptEntry.text,
          'date': today,
          'timestamp': FieldValue.serverTimestamp(),
      };
      await savePromptEntry('prompt_response',data);
      await loadPromptsData(userId ?? "");
      showSnackbar('Success', 'Saved successfully');
    } catch (e) {
      showSnackbar('Error', 'Failed to save : $e');
    }finally {
      showLoader.value = false;
    }
  }

  Future<void> loadPromptsData(String userId) async {
    if (userId == null) {
      return;
    }
    else{
      promptList = await fetchPromptsData('prompt_response',userId);
      todayPrompt.value = promptList
          .where((promptEntry) => promptEntry['date'] == today)
          .toList();
      promptList.sort((a, b) {
        Timestamp timeA = a['timestamp'] as Timestamp;
        Timestamp timeB = b['timestamp'] as Timestamp;
        return timeB.compareTo(timeA); // Sorting in descending order
      });
      promptDataList.assignAll(promptList);
    }
  }

  @override
  void onInit() {
    if (userId != null) {
      loadPromptsData(userId!);
      getRandomPrompts();
    }
    super.onInit();
  }

  @override
  void onClose() {
    userPromptEntry.dispose();
    promptList.clear();
    promptDataList.clear();
    todayPrompt.clear();
    selectedPrompt.value = "";
    super.onClose();
  }
}