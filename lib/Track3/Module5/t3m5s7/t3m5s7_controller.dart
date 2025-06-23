import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:research_app/firebase/firebase_utils.dart';

class T3m5s7Controller extends GetxController {
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  final ScreenTimeService screenTimeService = ScreenTimeService();
  late DocumentReference? activityDocRef;

  // final List<String> questions = [
  //   "You, observer are the constant. Actors can come and go on the stage. Detaching yourself is not always easy to do when things are going wrong in your life- still, we have to remember we have agency over this gap where we make decision to react..ultimately, conscious positive decisions end up making things better.\n\nChoose a particular difficult actor, who is getting in the way of the way you want the play to be- on stage.\n\nTry to think: Can I influence how this actor is impacting me in any way?\n\nImagine the actor is on stage because of something within your sphere of control— you are the director of the play. For example, a difficult conversation you’ve been postponing, or a practical step you could take to resolve or improve an issue. What would it be in your case?",
  //   "Now imagine the actor is part of someone else’s play. You have no real ability to change the external circumstances that brought it to your stage—maybe it’s a friend’s or partner’s choice you can’t control, or a past event that’s set in stone. What intentional decisions would you make to deal with this?",
  // ];

  // TextEditingController answer1 = TextEditingController();
  // TextEditingController answer2 = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    if (userId != null) {
      screenTimeService
          .logScreenEntry(userId!, "track-3", "module-5", "screen-7")
          .then((ref) {
        activityDocRef = ref;
      });
    }
  }

  @override
  void onClose() {
    if (userId != null && activityDocRef != null) {
      screenTimeService.logScreenExit(
        activityDocRef: activityDocRef!,
        // questions: questionMap,
        // answers: answerMap,
      );
      //   List<String> collectedAnswers = [
      //     answer1.text,
      //     answer2.text,
      //   ];
      //   Map<int, String> questionMap = {};
      //   Map<int, String> answerMap = {};
      //
      //   for (int i = 0; i < questions.length; i++) {
      //     questionMap[i + 1] = questions[i];
      //     answerMap[i + 1] =
      //     i < collectedAnswers.length ? collectedAnswers[i] : "";
      //   }
      //   screenTimeService.logScreenExit(
      //     activityDocRef:activityDocRef!,
      //     questions: questionMap,
      //     answers: answerMap,
      //   );
      // }
      // answer1.dispose();
      super.onClose();
    }
  }
}
