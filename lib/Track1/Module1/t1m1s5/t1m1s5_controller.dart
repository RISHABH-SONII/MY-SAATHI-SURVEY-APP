import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/components/flashCardModel.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T1m1s5Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  RxList<RxBool> isFlippedList = <RxBool>[].obs;
  late DocumentReference? activityDocRef;

  final List<FlashCardModel> flashCardData = [
    FlashCardModel(
      title: "Fortune Telling",
      examples: [
        "I just know I’m going to fail.",
        "I’ll probably get fired if I don’t finish this project tonight."
      ],
      description:
          "Fortune telling is predicting a negative future without evidence. We often slip into worst-case 'what-if' spirals when anxious, jumping from one worry to the next until a small concern becomes a catastrophe in our minds.",
      counterStrategy:
          "Think of your scary prediction as only one possibility. Ask, 'What are other potential outcomes?' and rate how likely each is on a scale of 0–100%. This helps replace inevitability with a more balanced perspective.",
    ),
    FlashCardModel(
      title: "Mind Reading",
      examples: [
        "My teacher thinks I’m doing a terrible job.",
        "They haven’t replied; they must be mad at me.",
      ],
      description:
          "Mind reading assumes you know what others think—usually something negative—without actual proof. It comes from anxiety or insecurity, leading us to misinterpret small cues as major signals.",
      counterStrategy:
          "Ask yourself if you have solid evidence for the belief. Consider other explanations or simply wait for more information. Direct communication often clears up misunderstandings faster than guessing.",
    ),
    FlashCardModel(
      title: "Catastrophizing",
      examples: [
        "If my fear comes true, I won’t survive it.",
        "Missing one deadline means my entire career is over."
      ],
      description:
          "Catastrophizing involves amplifying a possible negative event until it feels unmanageable. Words like “awful” or “unbearable” create overwhelming anxiety, making typical obstacles seem impossible to handle.",
      counterStrategy:
          "Assess the real likelihood of your worst-case outcome, and think about possible solutions if it did happen. Focusing on how you’d cope—instead of how you’d collapse—lowers panic and restores a sense of control.",
    ),
    FlashCardModel(
      title: "All-or-Nothing Thinking",
      examples: [
        "If it’s not perfect, it’s a total disaster.",
        "I’m either a winner or a loser—no in-between."
      ],
      description:
          "This pattern sees things in black-or-white extremes. It often feels simpler to categorize events or people, but life usually contains many shades of gray that get overlooked.",
      counterStrategy:
          "Recognize partial wins and mixed outcomes. You don’t have to be entirely successful or a complete failure—allow for a range of possibilities, and remind yourself that perfection isn’t the only good outcome.",
    ),
    FlashCardModel(
      title: "Negative Filtering",
      examples: [
        "They only complimented me because they felt sorry for me.",
        "A couple of people looked bored, so my entire presentation was terrible."
      ],
      description:
      "Negative filtering blocks out positive evidence and zeroes in on the negatives, causing a skewed perspective. This mindset can become reinforced  very strongly because we expect things to go wrong and continuously brush off good feedback.",
      counterStrategy:
      "Seek evidence that contradicts the negative view. When something goes right or someone offers praise, accept it as genuine instead of dismissing it. Balancing the scales with positive evidence builds a more accurate picture.",
    ),
    FlashCardModel(
      title: "Overgeneralizing",
      examples: [
        "I messed up once; I always mess everything up.",
        "That person turned me down, so I’ll never find anyone."
      ],
      description:
      "Overgeneralizing stretches one or a few incidents into a universal pattern. Our brains crave simplicity and jump to big conclusions that ignore other, more favorable data points.",
      counterStrategy:
      "Collect counterexamples. If you’re sometimes on time or occasionally successful, that breaks the “always/never” narrative. Recognizing even small exceptions helps dismantle the overarching assumption.",
    ),
    FlashCardModel(
      title: "Should-ing",
      examples: [
        "I shouldn’t feel anxious like this.",
        "He should have texted me by now."
      ],
      description:
      "“Should” statements impose rigid expectations on ourselves or others. When reality clashes with these demands, guilt, anger, or disappointment often takes over.",
      counterStrategy:
      "Notice how “shoulds” intensify frustration. Try more flexible language: “I’d like to feel calmer” or “I wish he had texted.” Accepting reality, rather than battling it with “shoulds,” helps you adapt more smoothly.",
    ),
    FlashCardModel(
      title: "Labeling",
      examples: [
        "I’m an idiot.",
        "She’s a jerk."
      ],
      description:
      "Labeling shrinks a person (including ourselves) to one negative descriptor, ignoring everything else they are. It usually appears when tensions run high, preventing more nuanced judgments.",
      counterStrategy:
      "Swap out the global label for a specific description of behavior. Instead of “I’m an idiot,” say “I made a mistake this time.” Recognizing the complexity in people defuses harsh labels and invites change.",
    ),
    FlashCardModel(
      title: "Personalization",
      examples: [
        "They’re upset; it’s definitely my fault.",
        "If they didn’t have fun, I must have ruined their night."
      ],
      description:
      "Personalization involves assuming you’re responsible for events or moods that may have little to do with you. It often stems from overestimating your control in social situations.",
      counterStrategy:
      "Ask yourself if there are other explanations for why someone is upset or why an event fell flat. Realizing that many factors contribute to a situation helps lift the pressure of feeling solely to blame.",
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    isFlippedList.value = List.generate(flashCardData.length, (index) => false.obs);
    if (userId != null) {
      screenTimeService.logScreenEntry(
          userId!, "track-1", "module-1", "screen-5").then((ref) {
        activityDocRef = ref;
      });
    }
  }
  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef:activityDocRef!,
      );
    }
    super.onClose();
  }
  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //         userId!, "track-1", "module-1", "screen-5");
  //   }
  // }
  void flipCard(int index) {
    isFlippedList[index].value = !isFlippedList[index].value;
    // isFlippedList.refresh(); // Notify GetX to update UI
  }
}
