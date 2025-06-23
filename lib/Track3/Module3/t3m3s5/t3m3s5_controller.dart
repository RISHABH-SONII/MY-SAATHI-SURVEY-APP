import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m3s5Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  String screenQuestion =
      "Sometimes, when you’re caught in a storm of emotions, trying to force yourself not to think about it only makes it louder—just like trying not to think of a white polar bear ( You are thinking about it now, right?) Instead, engage in a simple, distracting activity that you find pleasurable. Write some down or choose something from the list.";
  TextEditingController answer1 = TextEditingController();
  final List<String> distractingActivities = [
    'Cook your favorite meal',
    'Go out and have a cup of coffee with a friend',
    'Work out',
    'Listen to your favorite music (and maybe dance)',
    'Watch a movie at home or a TV show',
    'Pick up a new hobby (yoga, Pilates, etc.)',
    'Take a hot bubble bath',
    'Visit a museum or a gallery',
    'Play an instrument, or start learning to play one',
    'Simply go for a walk outside',
    'Play a game with your friends (Monopoly, Clue)',
    'Call a friend or a family member and chat',
    'Chat online with your friends',
    'Go shopping and browse around',
    'Start writing a book',
    'Meditate',
    'Listen to music',
    'Read a magazine or the newspaper',
    'Get a massage or go to a beauty salon',
    'Watch a sports event (baseball, basketball)',
    'Buy some plants or do some gardening',
    'Go to the movies or watch a play',
    'Read your favorite book genre',
    'Play video games',
    'Play with your pet or give it a bath',
    'Go on a date with your loved one',
    'Have a picnic or go for a hike',
    'Take a nap or sleep',
    'Listen to a podcast you enjoy or the radio',
    'Start a diary',
    'Do karaoke',
    'Eat snacks or something you enjoy',
    'Go outside and enjoy the sunshine',
    'Watch YouTube or visit a Website you like',
    'Read comic books',
    'Go for a drive or take the public transportation',
    'Create new art that you enjoy',
    'Go out and have your favorite lunch',
    'Draw a painting, or do some coloring',
    'Do some work or finish up some chores',
    'Buy a gift for a loved one or a friend',
    'Go swimming in the local pool',
    'Dress nice and go out',
    'Watch stand-up comedy',
  ];
  // RxString selectedDistractingActivities = "".obs;

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-3", "screen-5")
          .then((ref) {
        activityDocRef = ref;
      });
    }
  }

  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef:activityDocRef!,
        singleQuestion: screenQuestion,
        singleAnswer: answer1.text,
      );
    }
    answer1.dispose();
    super.onClose();
  }

  // @override
  // void dispose() {
  //   super.dispose();
  //   if (userId != null) {
  //     screenTimeService.logScreenExit(
  //       userId!,
  //       "track-3",
  //       "module-3",
  //       "screen-5",
  //       singleQuestion: screenQuestion,
  //       singleAnswer: answer1.text,
  //     );
  //   }
  //   answer1.dispose();
  // }
}
