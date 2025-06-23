import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class SoothingActivitiesController extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  TextEditingController s9TextController = TextEditingController();
  late DocumentReference? activityDocRef;

  String fetchedValue = "";

  final Map<String, SectionInfo> mainDescription = {
    "Immediate Activities": const SectionInfo(
      header: "Section 1: When You’re Feeling Overwhelmed – Do It Now",
      description:
          "Take a moment to quickly calm yourself with one or more of these strategies when you can't do anything else.",
    ),
    "Later Activities": const SectionInfo(
      header: "Section 2: When You’re Anticipating Stressful Situations",
      description:
          "Prepare for upcoming challenges with a few self-soothing ideas. Choose one or more strategies to help calm you before a stressful event.",
    ),
    "Daily Activities": const SectionInfo(
      header: "Section 3: Daily Self-Soothing Habits",
      description:
          "Develop a routine that nurtures your well-being every day. Select one or more habits to integrate into your daily schedule.",
    ),
  };

  Map<String, List<Map<String, String>>> listPoints = {
    "Immediate Activities": [
      {
        "bold": "Take Five Cleansing Breaths:",
        "light":
            "Focus on slow, deep breaths to help reset your nervous system."
      },
      {
        "bold": "Self-Massage:",
        "light": "Gently rub your neck, shoulders, or hands to ease tension."
      },
      {
        "bold": "Chew Gum:",
        "light": "Chewing gum can help distract and soothe your mind"
      },
      {
        "bold": "Sip a Soothing Warm Drink:",
        "light": "Enjoy a non-caffeinated warm beverage like herbal tea."
      },
      {
        "bold": "Wear a Familiar Scent:",
        "light":
            "Put on a favorite perfume or cologne that makes you feel comforted."
      },
      {
        "bold": "Suck on Hard Candy: ",
        "light": "Let a bit of sweetness help distract your thoughts."
      },
      {
        "bold": "Stretch:",
        "light": "Do a few simple stretches to release built-up tension."
      },
      {
        "bold": "Sit in the Sun:",
        "light": "Spend a few moments in natural light to boost your mood."
      },
    ],
    "Later Activities": [
      {
        "bold": "Take a Warm Shower or Bath:",
        "light":
            "Enjoy the calming effects of warm water on your muscles and mind."
      },
      {
        "bold": "Get a Massage:",
        "light":
            "If possible, treat yourself to a quick massage to relieve stress."
      },
      {
        "bold": "Wear Your Most Comfortable Clothes:",
        "light": "Dress in something that makes you feel cozy and at ease."
      },
      {
        "bold": "Enjoy a Favorite Meal:",
        "light": "Savor a dish you love to help create positive associations."
      },
      {
        "bold": "Burn Scented Candles: ",
        "light":
            "Light a candle with a soothing aroma to create a calming atmosphere."
      },
      {
        "bold": "Take a Walk Outdoors: ",
        "light": "A brief walk in nature can help clear your mind."
      },
      {
        "bold": "Arrange and Smell Flowers:",
        "light": "Enjoy the natural fragrance and beauty of fresh blooms."
      },
      {
        "bold": "Listen to Quiet Music: ",
        "light":
            "Choose soft, calming tunes to prepare your mind for the day ahead."
      },
    ],
    "Daily Activities": [
      {
        "bold": "Take Care of a Pet: ",
        "light": "Spend quality time with a pet for comfort and companionship."
      },
      {
        "bold": "Cook or Bake:",
        "light":
            "Engage in making your favorite meal or treat, enjoying the process and results."
      },
      {
        "bold": "Meditate or Relax in a Quiet Place:",
        "light":
            "Dedicate a few minutes to sitting in silence and focusing on your breath."
      },
      {
        "bold": "Read a Book:",
        "light": "Immerse yourself in a good story to give your mind a break."
      },
      {
        "bold": "Listen to “Quiet” Music: ",
        "light": "Let soft music create a peaceful background for your day."
      },
      {
        "bold": "Watch a Funny Movie or Show: ",
        "light": "Laughter is a great way to soothe stress."
      },
      {
        "bold": "Work on a Hobby: ",
        "light":
            "Dedicate time to a hobby you love (e.g., drawing, playing an instrument, or gardening)."
      },
      {
        "bold": "Rock in a Chair for 10 Minutes:",
        "light": "A gentle, rhythmic motion can be very calming."
      },
      {
        "bold": "Garden:",
        "light": "Connect with nature by tending to plants or flowers."
      },
    ],
  };

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-2", "screen-9(soothing_activities)")
          .then((ref) {
        activityDocRef = ref;
      });
    }
    fetchedValue = Get.arguments;
    print("fetchedValue : $fetchedValue");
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
  //         userId!, "track-3", "module-2", "screen-9(soothing_activities)");
  //   }
  // }
}

class SectionInfo {
  final String header;
  final String description;

  const SectionInfo({required this.header, required this.description});
}
