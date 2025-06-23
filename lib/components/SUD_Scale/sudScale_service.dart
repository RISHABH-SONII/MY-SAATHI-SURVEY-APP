import 'package:get/get.dart';
class SudScaleService extends GetxService{
  RxDouble sliderValue = 0.0.obs;
  final Map<String, String> questionsAnswers = {
    "What is the SUD Scale?":
    "The Subjective Units of Distress (SUD) Scale is a simple 0-10 rating system that measures how intensely you feel discomfort, anxiety, or emotional distress in a particular moment.",

    "How do I use the SUD Scale?":
    "Think of a situation or memory causing distress, then pick a number from 0 (no distress) to 10 (extreme distress). You can use it before, during, and after a coping technique (like deep breathing or journaling) to see if your distress level changes.",

    "Why is it useful?":
    "**Self-Awareness:** It helps you notice how you're feeling right now.\n\n"
        "**Tracking Progress:** Repeated ratings show if techniques or treatments are helping reduce distress over time.\n\n"
        "**Communication:** You can quickly share your distress level with a therapist, friend, or support person.",

    "What are the limitations?":
    "It's a subjective scale based on your personal perception, so it can fluctuate with mood or context. While it's useful as a self-monitoring tool, it’s not meant to diagnose mental health conditions."
  };

  final List<String> SudScaleContent = [
    "Complete relaxation, no distress",
    "Very relaxed",
    "Peaceful, calm, content",
    "\"Normal\"-alert, some tension to maintain focus",
    "mild tension, worry, sadness, irritation, but easily tolerated",
    "feeling down or worried, but not enough to cause significant distress",
    "a “bad day” but still able to function",
    "agitated, tense, beginning to feel overwhelmed",
    "Overwhelming emotions difficult to tolerate or focus",
    "Ready to explode, unable to think clearly",
    "completely overwhelmed, unable to think, only react, max distress",
  ];

  String getCustomSudContent(int value) {
    if (value <= 2) {
      return "Feeling numb or heavily disconnected.";
    } else if (value <= 4) {
      return "Sensing a mild dip in mood or energy, a hint of apathy creeping in.";
    } else if (value <= 6) {
      return "Calm, balanced, and able to handle stress effectively.";
    } else if (value <= 8) {
      return "Tension and anxiety rising, noticing restlessness or irritability.";
    } else {
      return "Overwhelmed or panicky, emotions feel unmanageable without immediate coping steps.";
    }
  }
}