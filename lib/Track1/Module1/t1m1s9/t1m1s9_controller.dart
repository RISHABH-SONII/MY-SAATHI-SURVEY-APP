import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m1s9Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  TextEditingController answer1 = TextEditingController();
  TextEditingController answer2 = TextEditingController();
  TextEditingController answer3 = TextEditingController();
  TextEditingController answer4 = TextEditingController();
  TextEditingController answer5 = TextEditingController();

  final List<String> questions = [
    'What is the upsetting situation that you are facing, or faced? Be as specific as you can with facts.',
    "What are the thoughts that are coming into your head?",
    'Could you identify some Thought Trap(s) here?:',
    'How Do You Feel?',
    'What did you do or wanted to do? This can also include things that you wanted to do but didn’t do. ( e.g- i wanted to confront her, but i didn’t.)',
  ];

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-1", "module-1", "screen-9")
          .then((ref) {
        activityDocRef = ref;
      });
    }
  }

  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      List<String> collectedAnswers = [
        answer1.text,
        answer2.text,
        answer3.text,
        answer4.text,
        answer5.text,
      ];

      Map<int, String> questionMap = {};
      Map<int, String> answerMap = {};

      for (int i = 0; i < questions.length; i++) {
        questionMap[i + 1] = questions[i]; // q1, q2, q3...
        answerMap[i + 1] = i < collectedAnswers.length
            ? collectedAnswers[i]
            : ""; // a1, a2, a3...
      }
      screenTimeService.logScreenExit(
          activityDocRef: activityDocRef!,
          questions: questionMap,
          answers: answerMap);
    }
    super.onClose();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  //   if(userId != null){
  //     List<String> collectedAnswers = [
  //       answer1.text,
  //       answer2.text,
  //       answer3.text,
  //       answer4.text,
  //       answer5.text,
  //     ];
  //
  //     Map<int, String> questionMap = {};
  //     Map<int, String> answerMap = {};
  //
  //     for (int i = 0; i < questions.length; i++) {
  //       questionMap[i + 1] = questions[i]; // q1, q2, q3...
  //       answerMap[i + 1] = i < collectedAnswers.length ? collectedAnswers[i] : ""; // a1, a2, a3...
  //     }
  //     screenTimeService.logScreenExit(userId!, "track-1", "module-1", "screen-10",questions: questionMap,answers: answerMap);
  //   }
  // }
  var selectedThoughtTrap = <DropdownItem<String>>[].obs;

  List<DropdownItem<String>> get thoughtTraps => [
        DropdownItem(
            value: "Fortune Telling",
            label:
                "(Fortune Telling) - Predicting negative outcomes without evidence."),
        DropdownItem(
            value: "Mind Reading",
            label:
                "(Mind Reading) - Assuming you know what others are thinking, usually something negative."),
        DropdownItem(
            value: "Catastrophizing",
            label:
                "(Catastrophizing) - Expecting the worst possible outcome, making it seem unmanageable."),
        DropdownItem(
            value: "All-or-Nothing Thinking",
            label:
                "(All-or-Nothing Thinking) - Seeing things in extremes with no middle ground (e.g., success or failure)."),
        DropdownItem(
            value: "Negative Filtering (Discounting Positives)",
            label:
                "(Negative Filtering (Discounting Positives)) - Focusing only on the negatives and ignoring or downplaying the positives."),
        DropdownItem(
            value: "Overgeneralization",
            label:
                "(Overgeneralization) - Making broad conclusions based on a single event or limited evidence."),
        DropdownItem(
            value: "Should-ing",
            label:
                "(Should-ing) - Holding rigid rules for yourself, others, or the world that often lead to frustration or guilt."),
        DropdownItem(
            value: "Labeling",
            label:
                "(Labeling) - Assigning negative labels to yourself or others based on a single trait or action."),
        DropdownItem(
            value: "Personalization",
            label:
                "(Personalization) -  Taking responsibility for events outside your control or blaming yourself for everything."),
      ];

  void updateSelectedThoughtTraps(List<String> selectedValues) {
    selectedThoughtTrap.value = selectedValues.map((value) {
      final dropdownItem = thoughtTraps.firstWhere(
        (item) => item.label == value,
        orElse: () => DropdownItem(value: value, label: value),
      );
      return DropdownItem(
          value: dropdownItem.value,
          label: dropdownItem.value); // Show short name in chips
    }).toList();
  }

  var selectedCommonFeel = <DropdownItem<String>>[].obs;

  List<DropdownItem<String>> get commonFeel => [
        DropdownItem(value: "Accepting", label: "Accepting"),
        DropdownItem(value: "Calm", label: "Calm"),
        DropdownItem(value: "Centered", label: "Centered"),
        DropdownItem(value: "Content", label: "Content"),
        DropdownItem(value: "Fulfilled", label: "Fulfilled"),
        DropdownItem(value: "Patient", label: "Patient"),
        DropdownItem(value: "Peaceful", label: "Peaceful"),
        DropdownItem(value: "Present", label: "Present"),
        DropdownItem(value: "Relaxed", label: "Relaxed"),
        DropdownItem(value: "Serene", label: "Serene"),
        DropdownItem(value: "Trusting", label: "Trusting"),
        DropdownItem(value: "Open", label: "Open"),
        DropdownItem(value: "Joy", label: "Joy"),
        DropdownItem(value: "Amazed", label: "Amazed"),
        DropdownItem(value: "Awe", label: "Awe"),
        DropdownItem(value: "Bliss", label: "Bliss"),
        DropdownItem(value: "Delighted", label: "Delighted"),
        DropdownItem(value: "Eager", label: "Eager"),
        DropdownItem(value: "Ecstatic", label: "Ecstatic"),
        DropdownItem(value: "Enchanted", label: "Enchanted"),
        DropdownItem(value: "Energized", label: "Energized"),
        DropdownItem(value: "Engaged", label: "Engaged"),
        DropdownItem(value: "Enthusiastic", label: "Enthusiastic"),
        DropdownItem(value: "Excited", label: "Excited"),
        DropdownItem(value: "Free", label: "Free"),
        DropdownItem(value: "Happy", label: "Happy"),
        DropdownItem(value: "Inspired", label: "Inspired"),
        DropdownItem(value: "Invigorated", label: "Invigorated"),
        DropdownItem(value: "Lively", label: "Lively"),
        DropdownItem(value: "Passionate", label: "Passionate"),
        DropdownItem(value: "Playful", label: "Playful"),
        DropdownItem(value: "Radiant", label: "Radiant"),
        DropdownItem(value: "Refreshed", label: "Refreshed"),
        DropdownItem(value: "Rejuvenated", label: "Rejuvenated"),
        DropdownItem(value: "Renewed", label: "Renewed"),
        DropdownItem(value: "Satisfied", label: "Satisfied"),
        DropdownItem(value: "Thrilled", label: "Thrilled"),
        DropdownItem(value: "Vibrant", label: "Vibrant"),
        DropdownItem(value: "Alive", label: "Alive"),
        DropdownItem(value: "Angry", label: "Angry"),
        DropdownItem(value: "Annoyed", label: "Annoyed"),
        DropdownItem(value: "Agitated", label: "Agitated"),
        DropdownItem(value: "Aggravated", label: "Aggravated"),
        DropdownItem(value: "Bitter", label: "Bitter"),
        DropdownItem(value: "Contempt", label: "Contempt"),
        DropdownItem(value: "Cynical", label: "Cynical"),
        DropdownItem(value: "Disdain", label: "Disdain"),
        DropdownItem(value: "Disgruntled", label: "Disgruntled"),
        DropdownItem(value: "Disturbed", label: "Disturbed"),
        DropdownItem(value: "Edgy", label: "Edgy"),
        DropdownItem(value: "Exasperated", label: "Exasperated"),
        DropdownItem(value: "Frustrated", label: "Frustrated"),
        DropdownItem(value: "Furious", label: "Furious"),
        DropdownItem(value: "Grouchy", label: "Grouchy"),
        DropdownItem(value: "Hostile", label: "Hostile"),
        DropdownItem(value: "Impatient", label: "Impatient"),
        DropdownItem(value: "Irritated", label: "Irritated"),
        DropdownItem(value: "Irate", label: "Irate"),
        DropdownItem(value: "Moody", label: "Moody"),
        DropdownItem(value: "On edge", label: "On edge"),
        DropdownItem(value: "Outraged", label: "Outraged"),
        DropdownItem(value: "Pissed", label: "Pissed"),
        DropdownItem(value: "Resentful", label: "Resentful"),
        DropdownItem(value: "Upset", label: "Upset"),
        DropdownItem(value: "Vindictive", label: "Vindictive"),
        DropdownItem(value: "Courageous", label: "Courageous"),
        DropdownItem(value: "Adventurous", label: "Adventurous"),
        DropdownItem(value: "Brave", label: "Brave"),
        DropdownItem(value: "Capable", label: "Capable"),
        DropdownItem(value: "Confident", label: "Confident"),
        DropdownItem(value: "Daring", label: "Daring"),
        DropdownItem(value: "Determined", label: "Determined"),
        DropdownItem(value: "Grounded", label: "Grounded"),
        DropdownItem(value: "Proud", label: "Proud"),
        DropdownItem(value: "Strong", label: "Strong"),
        DropdownItem(value: "Worthy", label: "Worthy"),
        DropdownItem(value: "Valiant", label: "Valiant"),
        DropdownItem(value: "Powerful", label: "Powerful"),
        DropdownItem(value: "Connected", label: "Connected"),
        DropdownItem(value: "Loving", label: "Loving"),
        DropdownItem(value: "Affectionate", label: "Affectionate"),
        DropdownItem(value: "Caring", label: "Caring"),
        DropdownItem(value: "Compassion", label: "Compassion"),
        DropdownItem(value: "Empathy", label: "Empathy"),
        DropdownItem(value: "Safe", label: "Safe"),
        DropdownItem(value: "Warm", label: "Warm"),
        DropdownItem(value: "Curious", label: "Curious"),
        DropdownItem(value: "Fascinated", label: "Fascinated"),
        DropdownItem(value: "Interested", label: "Interested"),
        DropdownItem(value: "Intrigued", label: "Intrigued"),
        DropdownItem(value: "Involved", label: "Involved"),
        DropdownItem(value: "Stimulated", label: "Stimulated"),
        DropdownItem(value: "Sad", label: "Sad"),
        DropdownItem(value: "Anguish", label: "Anguish"),
        DropdownItem(value: "Depressed", label: "Depressed"),
        DropdownItem(value: "Despondent", label: "Despondent"),
        DropdownItem(value: "Disappointed", label: "Disappointed"),
        DropdownItem(value: "Discouraged", label: "Discouraged"),
        DropdownItem(value: "Forlorn", label: "Forlorn"),
        DropdownItem(value: "Gloomy", label: "Gloomy"),
        DropdownItem(value: "Grief", label: "Grief"),
        DropdownItem(value: "Heartbroken", label: "Heartbroken"),
        DropdownItem(value: "Hopeless", label: "Hopeless"),
        DropdownItem(value: "Lonely", label: "Lonely"),
        DropdownItem(value: "Longing", label: "Longing"),
        DropdownItem(value: "Melancholy", label: "Melancholy"),
        DropdownItem(value: "Sorrow", label: "Sorrow"),
        DropdownItem(value: "Teary", label: "Teary"),
        DropdownItem(value: "Unhappy", label: "Unhappy"),
        DropdownItem(value: "Weary", label: "Weary"),
        DropdownItem(value: "Yearning", label: "Yearning"),
        DropdownItem(value: "Despair", label: "Despair"),
        DropdownItem(value: "Numb", label: "Numb"),
        DropdownItem(value: "Aloof", label: "Aloof"),
        DropdownItem(value: "Bored", label: "Bored"),
        DropdownItem(value: "Confused", label: "Confused"),
        DropdownItem(value: "Distant", label: "Distant"),
        DropdownItem(value: "Empty", label: "Empty"),
        DropdownItem(value: "Indifferent", label: "Indifferent"),
        DropdownItem(value: "Isolated", label: "Isolated"),
        DropdownItem(value: "Lethargic", label: "Lethargic"),
        DropdownItem(value: "Listless", label: "Listless"),
        DropdownItem(value: "Removed", label: "Removed"),
        DropdownItem(value: "Resistant", label: "Resistant"),
        DropdownItem(value: "Shut down", label: "Shut down"),
        DropdownItem(value: "Uneasy", label: "Uneasy"),
        DropdownItem(value: "Withdrawn", label: "Withdrawn"),
        DropdownItem(value: "Disconnected", label: "Disconnected"),
        DropdownItem(value: "Embarrassed", label: "Embarrassed"),
        DropdownItem(value: "Shame", label: "Shame"),
        DropdownItem(value: "Ashamed", label: "Ashamed"),
        DropdownItem(value: "Inhibited", label: "Inhibited"),
        DropdownItem(value: "Mortified", label: "Mortified"),
        DropdownItem(value: "Mortified", label: "Mortified"),
        DropdownItem(value: "Self-conscious", label: "Self-conscious"),
        DropdownItem(value: "Useless", label: "Useless"),
        DropdownItem(value: "Weak", label: "Weak"),
        DropdownItem(value: "Worthless", label: "Worthless"),
        DropdownItem(value: "Afraid", label: "Afraid"),
        DropdownItem(value: "Afraid", label: "Afraid"),
        DropdownItem(value: "Panic", label: "Panic"),
        DropdownItem(value: "Paralyzed", label: "Paralyzed"),
        DropdownItem(value: "Paralyzed", label: "Paralyzed"),
        DropdownItem(value: "Fragile", label: "Fragile"),
        DropdownItem(value: "Helpless", label: "Helpless"),
        DropdownItem(value: "Sensitive", label: "Sensitive"),
        DropdownItem(value: "Grateful", label: "Grateful"),
        DropdownItem(value: "Appreciative", label: "Appreciative"),
        DropdownItem(value: "Blessed", label: "Blessed"),
        DropdownItem(value: "Fortunate", label: "Fortunate"),
        DropdownItem(value: "Grace", label: "Grace"),
        DropdownItem(value: "Humbled", label: "Humbled"),
        DropdownItem(value: "Lucky", label: "Lucky"),
        DropdownItem(value: "Moved", label: "Moved"),
        DropdownItem(value: "Thankful", label: "Thankful"),
        DropdownItem(value: "Touched", label: "Touched"),
        DropdownItem(value: "Guilt", label: "Guilt"),
        DropdownItem(value: "Regret", label: "Regret"),
        DropdownItem(value: "Remorseful", label: "Remorseful"),
        DropdownItem(value: "Sorry", label: "Sorry"),
        DropdownItem(value: "Hopeful", label: "Hopeful"),
        DropdownItem(value: "Encouraged", label: "Encouraged"),
        DropdownItem(value: "Expectant", label: "Expectant"),
        DropdownItem(value: "Optimistic", label: "Optimistic"),
        DropdownItem(value: "Powerless", label: "Powerless"),
        DropdownItem(value: "Impotent", label: "Impotent"),
        DropdownItem(value: "Incapable", label: "Incapable"),
        DropdownItem(value: "Resigned", label: "Resigned"),
        DropdownItem(value: "Tender", label: "Tender"),
        DropdownItem(value: "Self-loving", label: "Self-loving"),
        DropdownItem(value: "Vulnerable", label: "Vulnerable"),
        DropdownItem(value: "Stressed/Tense", label: "Stressed/Tense"),
        DropdownItem(value: "Burned out", label: "Burned out"),
        DropdownItem(value: "Cranky", label: "Cranky"),
        DropdownItem(value: "Reflective", label: "Reflective"),
        DropdownItem(value: "Exhausted", label: "Exhausted"),
        DropdownItem(value: "Frazzled", label: "Frazzled"),
        DropdownItem(value: "Overwhelm", label: "Overwhelm"),
        DropdownItem(value: "Rattled", label: "Rattled"),
        DropdownItem(value: "Unsettled", label: "Unsettled"),
        DropdownItem(value: "Doubt", label: "Doubt"),
        DropdownItem(value: "Depleted", label: "Depleted"),
        DropdownItem(value: "Perplexed", label: "Perplexed"),
        DropdownItem(value: "dissatisfied", label: "dissatisfied"),
        DropdownItem(value: "Trapped", label: "Trapped"),
        DropdownItem(value: "Uninterested", label: "Uninterested"),
        DropdownItem(value: "Fear", label: "Fear"),
        DropdownItem(value: "Alarmed", label: "Alarmed"),
        DropdownItem(value: "Anxious", label: "Anxious"),
        DropdownItem(value: "Apprehensive", label: "Apprehensive"),
        DropdownItem(value: "Concerned", label: "Concerned"),
        DropdownItem(value: "Cowardly", label: "Cowardly"),
        DropdownItem(value: "Dread", label: "Dread"),
        DropdownItem(value: "Frightened", label: "Frightened"),
        DropdownItem(value: "Hesitant", label: "Hesitant"),
        DropdownItem(value: "Insecure", label: "Insecure"),
        DropdownItem(value: "Nervous", label: "Nervous"),
        DropdownItem(value: "Overwhelmed", label: "Overwhelmed"),
        DropdownItem(value: "Panicked", label: "Panicked"),
        DropdownItem(value: "Paranoid", label: "Paranoid"),
        DropdownItem(value: "Scared", label: "Scared"),
        DropdownItem(value: "Shaky", label: "Shaky"),
        DropdownItem(value: "Terrified", label: "Terrified"),
        DropdownItem(value: "Tense", label: "Tense"),
        DropdownItem(value: "Worried", label: "Worried"),
      ];

  void updateSelectedCommonFeel(List<String> selectedValues) {
    selectedCommonFeel.value = selectedValues
        .map((value) => DropdownItem(value: value, label: value))
        .toList();
  }
}
