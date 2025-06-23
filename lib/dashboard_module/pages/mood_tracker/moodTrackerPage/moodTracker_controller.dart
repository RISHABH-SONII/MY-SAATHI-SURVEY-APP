import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/utils/user_preferences.dart';
import 'package:collection/collection.dart';

class MoodTrackerController extends GetxController {
  RxString appVersion = "Loading...".obs;
  RxString selectedMood = "".obs;
  RxString savedDate = "".obs;
  var moodDataList = <Map<String, dynamic>>[].obs;
  RxList<String> questionsList = <String>[].obs;
  RxList<String> answersList = <String>[].obs;
  String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
  TextEditingController answer1 = TextEditingController();
  TextEditingController answer2 = TextEditingController();
  TextEditingController answer3 = TextEditingController();
  int maxQuestions = 0;
  List<Map<String, dynamic>> userMoods = [];
  List<Map<String, dynamic>> todayMoods = [];


  @override
  void onInit() {
    super.onInit();
    getAppVersion();
    loadSelectedMood();
    fetchMoodDetails();
  }

  Future<void> getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appVersion.value = packageInfo.version;
  }

  Future<void> fetchMoodDetails() async {
    userMoods = await getMoodDetailsFromFirestore();

    print("UserMoods : $userMoods");
    print("todayDate : $todayDate");

    todayMoods = userMoods
        .where((moodEntry) => moodEntry['date'] == todayDate)
        .toList();
    print("todayMoods : $todayMoods");
      userMoods.sort((a, b) {
        Timestamp timeA = a['entry_time'] as Timestamp;
        Timestamp timeB = b['entry_time'] as Timestamp;
        return timeB.compareTo(timeA); // Sorting in descending order
      });
      moodDataList.assignAll(userMoods);


      // Store all moods in the list
      extractQuestionsAndAnswers();
    // }
  }

  void extractQuestionsAndAnswers() {
    questionsList.clear();
    answersList.clear();
    for (var moodEntry in moodDataList) {
      int localMax = 0;
      while (moodEntry.containsKey("q$localMax") && moodEntry.containsKey("a$localMax")) {
        localMax++;
      }
      if (localMax > maxQuestions) {
        maxQuestions = localMax;
      }
    }

    for (var moodEntry in moodDataList) {
      print("MaxQuestions : $maxQuestions");
      for (int i = 0; i < maxQuestions; i++) { // Adjust based on max possible questions
        if (moodEntry.containsKey("q$i") && moodEntry.containsKey("a$i")) {
          questionsList.add(moodEntry["q$i"]);
          answersList.add(moodEntry["a$i"]);
        }
      }
    }
  }
  List<String> randomActivity = [
    "Listen to an upbeat song and let yourself dance around.",
        "Step outside for a brisk walk and feel the fresh air.",
        "Enjoy a warm, comforting cup of herbal tea.",
        "Take a few slow, deep breaths to calm your mind.",
        "Call a friend or family member for a quick, uplifting chat.",
        "Write down three things you’re grateful for today.",
        "Spend a few minutes on a hobby you love.",
        "Watch a short funny video or clip that makes you laugh.",
        "Read an inspiring quote and reflect on its meaning.",
        "Do a few simple stretches to relieve tension.",
        "Give yourself a genuine compliment for something you did well.",
        "Take a quick 10–15 minute power nap to recharge.",
        "Doodle or sketch freely, letting your creativity flow.",
        "Enjoy a nutritious, delicious snack mindfully.",
        "Gently massage your neck or shoulders to ease stress.",
        "Listen to calming nature sounds like rain or birds chirping.",
        "Spend some time with a pet or cuddle with a stuffed animal.",
        "Tidy up a small area like your desk to create a sense of order.",
        "Do a short burst of exercise, such as jumping jacks or push-ups.",
        "Recall a funny memory that brings a smile to your face.",
        "Read a page from an uplifting book or story.",
        "Sit quietly for a few minutes, focusing solely on your breath.",
        "Perform a random act of kindness for someone, even with a simple word.",
        "Put on your favorite song and dance like no one’s watching.",
        "Take a warm shower to relax and refresh your body.",
        "Close your eyes and visualize a serene, peaceful place.",
        "Spend a few minutes in the sun to boost your energy.",
        "Follow a short guided meditation to center your thoughts.",
        "Journal a few positive thoughts about your day.",
        "Plan a small, fun activity to look forward to later.",
  ];
  Map<String, List<Map<String, String>>> moodQuestions = {
    'Bad': [
      {'question': "What's going on?",'hint': "Here, you can note down about what's making you feel like this"},
      {'question': "On a scale of 1 - 5 (1 meaning not at all well and 5 meaning pretty awesome), How are you coping with your issues (e.g- depression, stress, anxiety) today?",'hint': "e.g-0"},
      {'question': "here's something you can do to give your mood a lil boost!",'hint': "Here, you can note down about what you can do to maintain this mood. Tip for the day: ( random activity appears)"},
    ],
    'Awful': [
      {'question': "What's going on?",'hint': "Here, you can note down about what's making you feel like this"},
      {'question': "On a scale of 1 - 5 (1 meaning not at all well and 5 meaning pretty awesome), How are you coping with your issues (e.g- depression, stress, anxiety) today?",'hint': "e.g-0"},
      {'question': "here's something you can do to give your mood a lil boost!",'hint': "Here, you can note down about what you can do to maintain this mood. Tip for the day: ( random activity appears)"},
    ],
    'Neutral': [
      {'question': "Sounds like an okay day. what's it been like today?",'hint': "Here, you can note down about what's making you feel just Neutral."},
      {'question': "On a scale of 1 - 5 (1 meaning not at all well and 5 meaning pretty awesome), How are you coping with your issues (e.g- depression, stress, anxiety) today ?",'hint': "e.g-0"},
      {'question': "here's something you can do to give your mood a lil boost!",'hint': "Here, you can note down about what you can do to maintain this mood. Tip for the day: ( random activity appears) "},
    ],
    'Great': [
      {'question': "What's going on?",'hint': "Here, you can note down about what's making you feel like this."},
      {'question': "On a scale of 1 - 5 (1 meaning not at all well and 5 meaning pretty awesome), How are you coping with your issues (e.g- depression, stress, anxiety) today?",'hint': "e.g-0"},
      {'question': "what can you keep on doing to keep the good times rolling?",'hint': "Here, you can note down about what you can do to maintain this mood. Tip for the day: ( random activity appears)"},
    ],
    'Good': [
      {'question': "What's going on?",'hint': "Here, you can note down about what's making you feel like this."},
      {'question': "On a scale of 1 - 5 (1 meaning not at all well and 5 meaning pretty awesome), How are you coping with your issues (e.g- depression, stress, anxiety) today?",'hint': "e.g-0"},
      {'question': "what can you keep on doing to keep the good times rolling?",'hint': "Here, you can note down about what you can do to maintain this mood. Tip for the day: ( random activity appears)"},
    ],
  };

  List<Map<String,String>> getMoodQuestionsWithTip(String mood){
    final List<Map<String,String>> questions = moodQuestions[mood] ?? [];
    final List<String> randomTip = randomActivity.toList()..shuffle();
    final String selectedTip = randomTip.first;

    return questions.mapIndexed((i,questionMap){
      if(i == questions.length-1){
        return {
          'question': questionMap['question']!,
          'hint': questionMap['hint']!.replaceAll(
            "( random activity appears)",
            selectedTip,
          ),
        };
      }
      else{
        return questionMap;
      }
    }).toList();
  }

  List<Map<String, dynamic>> moods = [
    {'image': 'assets/images/Angry.png', 'label': 'Awful'},
    {'image': 'assets/images/sad.png', 'label': 'Bad'},
    {'image': 'assets/images/content.png', 'label': 'Neutral'},
    {'image': 'assets/images/neutral.png', 'label': 'Good'},
    {'image': 'assets/images/happy.png', 'label': 'Great'},
  ];

  Future<void> loadSelectedMood() async {
    String? storedMood = await UserPref().getUserMood();
    String? storedDate = await UserPref().getUserMoodDate();

    if (storedDate == todayDate) {
      selectedMood.value = storedMood ?? "";
      savedDate.value = storedDate ?? todayDate;
    } else {
      selectedMood.value = "";
      savedDate.value = todayDate;
    }
  }

  Future<void> saveSelectedMood(String mood) async {
    await UserPref().saveUserMood(mood);
    selectedMood.value = mood;
    savedDate.value = todayDate;
  }
}

