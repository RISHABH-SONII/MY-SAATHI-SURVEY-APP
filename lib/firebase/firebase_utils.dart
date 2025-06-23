import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

final FirebaseFirestore _fireStore = FirebaseFirestore.instance;
final FirebaseAuth _auth = FirebaseAuth.instance;

Future<bool> signUpWithEmailPassword(
  String name,
  String email,
  String mobileNo,
  String age,
  String password,
) async {
  try {
    print("signUpWithEmailPassword called");
    UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email, password: password);
    User? user = userCredential.user;
    if (user != null) {
      await addUser(user.uid, name, email, mobileNo, age, password);
      // Now sign the user out and go to login page
      await _auth.signOut();
      return true;
    } else {
      return false;
    }
  } on FirebaseAuthException catch (e) {
    if (e.code == 'email-already-in-use') {
      throw "This email is already registered.";
    } else {
      throw e.message ?? "Registration failed. Please try again.";
    }
  } catch (e) {
    print("Signup error: ${e.toString()}");
    throw "An unexpected error occurred. Please try again.";
  }
}

Future<void> addUser(String uid, String name, String email, String mobileNo,
    String age, String password) async {
  try {
    String? fcmToken = await FirebaseMessaging.instance.getToken();
    CollectionReference users = _fireStore.collection('users');
    await users.doc(uid).set({
      'uid': uid,
      'name': name,
      'email': email,
      'age': age,
      'mobileNo': mobileNo,
      'password': password,
      'fcmToken': fcmToken,
      'createdAt': FieldValue.serverTimestamp(),
    });
  } catch (e) {
    // showSnackbar("Failed", e.toString());
    print("Firestore addUser error: $e");
  }
}

class ScreenTimeService {
  Future<DocumentReference> logScreenEntry(
      String userId, String track, String module, String screen) async {
    String screenId = '$track$module$screen';
    Timestamp entryTime = Timestamp.now();
    try {
      final docRef = await _fireStore
          .collection('collection_activity')
          .doc(userId)
          .collection('activities')
          .add({
        'activity_id': screenId,
        'entry_time': entryTime,
        'activity_time': 0,
      });

      print('Screen entry logged successfully!');
      return docRef;
    } catch (e) {
      print('Error logging screen entry: $e');
      rethrow;
    }
  }

  Future<void> logScreenExit({
    required DocumentReference activityDocRef,
    Map<int, String>? questions,
    Map<int, String>? answers,
    String? singleQuestion,
    String? singleAnswer,
    bool isDifferentQA = false,
  }) async {
    // String screenId = '$track$module$screen';
    Timestamp exitTime = Timestamp.now(); // Get current time as exit time

    try {
      DocumentSnapshot doc = await activityDocRef.get();

      if (doc.exists) {
        Timestamp entryTime = doc['entry_time'];
        int activityTime = exitTime.seconds - entryTime.seconds;

        // Prepare the update data map
        Map<String, dynamic> updateData = {
          'exit_time': exitTime,
          'activity_time': activityTime,
        };

        // Store single question-answer if provided
        if (singleQuestion != null && singleAnswer != null) {
          updateData['common_question'] = singleQuestion;
          updateData['entered_answer'] = singleAnswer;
        }
        // Dynamically add questions and answers (q1, a1, q2, a2...)
        if (questions != null && answers != null) {
          questions.forEach((index, question) {
            updateData['q$index'] = question;
            updateData['a$index'] = answers[index] ?? "";
          });
        }

        if (isDifferentQA == true &&
            singleQuestion != null &&
            answers != null) {
          updateData['common_question'] = singleQuestion;
          answers.forEach((index, answer) {
            updateData['a$index'] = answers[index] ?? "";
          });
        }

        // Update Firestore document
        await activityDocRef.update(updateData);

        print('Screen exit logged successfully!');
      }
    } catch (e) {
      print('Error logging screen exit: $e');
    }
  }
}

Future<void> saveMoodToFirestore(
  String mood, {
  Map<int, String>? questions,
  Map<int, String>? answers,
}) async {
  try {
    String userId = FirebaseAuth.instance.currentUser?.uid ?? "";
    if (userId.isEmpty) {
      print("User not logged in!");
      return;
    }

    print("userId: ${userId}");
    CollectionReference moodsCollection = FirebaseFirestore.instance
        .collection('collection_mood')
        .doc(userId)
        .collection('moods');

    String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    Timestamp currentTime = Timestamp.now();
    // Timestamp todayDate = DateFormat('yyyy-MM-dd').format(Timestamp.now());
    Map<String, dynamic> updateMoodCollection = {
      'mood': mood,
      'date': todayDate,
      'entry_time': currentTime,
    };

    if (questions != null && answers != null) {
      questions.forEach((index, question) {
        updateMoodCollection['q$index'] = question;
        updateMoodCollection['a$index'] = answers[index] ?? "";
      });
    }

    // Save the data properly
    await moodsCollection.doc().set(updateMoodCollection);

    print("Mood saved successfully!");
  } catch (e) {
    print("Error saving mood: $e");
  }
}

Future<List<Map<String, dynamic>>> getMoodDetailsFromFirestore() async {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Map<String, dynamic>> moods = [];
  try {
    String userId = FirebaseAuth.instance.currentUser?.uid ?? "";
    if (userId.isEmpty) {
      print("User not logged in!");
      return moods;
    }
    QuerySnapshot querySnapshot = await _firestore
        .collection('collection_mood')
        .doc(userId)
        .collection('moods')
        .get();

    for (var doc in querySnapshot.docs) {
      moods.add(doc.data() as Map<String, dynamic>);
    }
    print("Fetched moods: $moods");
  } catch (e) {
    print("Error saving mood: $e");
  }
  return moods;
}

Future<void> activityMonitor(
  String userId,
  String todayDate,
  String time,
  String activityName,
  String track,
  String module,
  String screen,
  int position, {
  int? pleasureValue,
  int? masteryValue,
  bool? upButtonActive,
  bool? downButtonActive,
}) async {
  String screenId = '$track$module$screen';

  try {
    final activityData = {
      "activity_id": screenId,
      "date": todayDate,
      "time": time,
      "activityName": activityName,
      "position": position,
      "createdAt": FieldValue.serverTimestamp(),
    };
    // Conditionally add optional values
    if (pleasureValue != null) {
      activityData["pleasureValue"] = pleasureValue;
    }
    if (masteryValue != null) {
      activityData["masteryValue"] = masteryValue;
    }
    if (upButtonActive != null) {
      activityData["upButtonActive"] = upButtonActive;
    }
    if (downButtonActive != null) {
      activityData["downButtonActive"] = downButtonActive;
    }
    await _fireStore
        .collection('$screenId monitor')
        .doc(userId)
        .collection('activity_tracker')
        .doc(todayDate)
        .collection('activities')
        .add(activityData);
    print('Activity logged successfully!');
  } catch (e) {
    print('Error logging activity data $e');
    rethrow;
  }
}

Future<List<Map<String, dynamic>>> fetchActivities(
    String userId, String todayDate, String screenId) async {
  try {
    final snapshot = await _fireStore
        .collection('$screenId monitor')
        .doc(userId)
        .collection('activity_tracker')
        .doc(todayDate)
        .collection('activities')
        .where('activity_id', isEqualTo: screenId)
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['docId'] = doc.id;
      return data;
    }).toList();
  } catch (e) {
    print('Error fetching activity data: $e');
    return [];
  }
}

Future<void> updateActivityPosition(
  String screenId,
  String userId,
  String todayDate,
  String docId,
  int newPosition,
) async {
  try {
    await _fireStore
        .collection('$screenId monitor')
        .doc(userId)
        .collection('activity_tracker')
        .doc(todayDate)
        .collection('activities')
        .doc(docId)
        .update({
      'position': newPosition,
    });
    print("Updated position for $docId to $newPosition");
  } catch (e) {
    print("Error updating activity position: $e");
    rethrow;
  }
}

Future<void> updateUpDownValue(
  String screenId,
  String userId,
  String todayDate,
  String docId, {
  bool? upButtonActive,
  bool? downButtonActive,
}) async {
  final dataToUpdate = <String, dynamic>{};

  if (upButtonActive != null) {
    dataToUpdate['upButtonActive'] = upButtonActive;
  }
  if (downButtonActive != null) {
    dataToUpdate['downButtonActive'] = downButtonActive;
  }

  if (dataToUpdate.isNotEmpty) {
    await FirebaseFirestore.instance
        .collection('$screenId monitor')
        .doc(userId)
        .collection('activity_tracker')
        .doc(todayDate)
        .collection('activities')
        .doc(docId)
        .update(dataToUpdate);
  }
}

Future<void> updatePleasureMasteryValue(
  String screenId,
  String userId,
  String todayDate,
  String docId, {
  int? pleasureValue,
  int? masteryValue,
}) async {
  try {
    Map<String, dynamic> updateData = {};

    if (pleasureValue != null) updateData['pleasureValue'] = pleasureValue;
    if (masteryValue != null) updateData['masteryValue'] = masteryValue;

    if (updateData.isNotEmpty) {
      await _fireStore
          .collection('$screenId monitor')
          .doc(userId)
          .collection('activity_tracker')
          .doc(todayDate)
          .collection('activities')
          .doc(docId)
          .update(updateData);

      print("Updated fields in Firestore: $updateData");
    } else {
      print("No fields to update.");
    }
  } catch (e) {
    print("Error updating activity values: $e");
    rethrow;
  }
}

// WorkSheet Methods
Future<void> saveWorkSheetData(
    String collectionName, Map<String, dynamic> data) async {
  final uid = _auth.currentUser?.uid;
  if (uid == null) return;
  try {
    final docRef = await FirebaseFirestore.instance
        .collection(collectionName)
        .doc(uid)
        .set(data, SetOptions(merge: true));
  } catch (e) {
    'Failed to save: $e';
  }
}

Future<Map<String, dynamic>?> fetchWorkSheetData(
    String collectionName, String userId) async {
  try {
    final snapshot = await FirebaseFirestore.instance
        .collection(collectionName)
        .doc(userId)
        .get();
    if (snapshot.exists) {
      final data = snapshot.data();
      if (data != null) {
        data['doc_id'] = snapshot.id; // include doc ID inside the returned map
        return data;
      }
    }
  } catch (e) {
    print('Error fetching worksheet data: $e');
  }
  return null;
}

Future<List<Map<String, dynamic>>> fetchUserGoals(String uid) async {
  final snapshot = await _fireStore
      .collection('collection_goals')
      .doc(uid)
      .collection('goals')
      .get();

  return snapshot.docs.map((doc) {
    final data = doc.data();
    return {
      'id': doc.id,
      'title': data['name'] ?? '',
      'category': data['category'] ?? '',
    };
  }).toList();
}

Future<bool> fetchDayStatus(String uid, String goalId, String date) async {
  final snapshot = await _fireStore
      .collection('collection_goals')
      .doc(uid)
      .collection('goals')
      .doc(goalId)
      .collection('logs')
      .doc(date)
      .get();

  return snapshot.exists ? (snapshot.data()?['isChecked'] ?? false) : false;
}

Future<String> addGoalToFirestore(
    String uid, String title, String category) async {
  final docRef = await _fireStore
      .collection('collection_goals')
      .doc(uid)
      .collection('goals')
      .add({
    'name': title,
    'category': category,
    'createdAt': DateTime.now(),
  });

  return docRef.id;
}

Future<void> updateGoalLog(
  String uid,
  String goalId,
  String date,
  String fullDate,
  String day,
  bool isChecked,
) async {
  await _fireStore
      .collection('collection_goals')
      .doc(uid)
      .collection('goals')
      .doc(goalId)
      .collection('logs')
      .doc(date)
      .set({
    'date': fullDate,
    'day': day,
    'isChecked': isChecked,
    'updatedAt': DateTime.now(),
  }, SetOptions(merge: true));
}

Future<String> addRemindersToFireStore(String uid, String reminderName,
    String moduleName, String selectedTime) async {
  final docRef = await _fireStore
      .collection('collection_reminders')
      .doc(uid)
      .collection('reminders')
      .add({
    'reminderName': reminderName,
    'moduleName': moduleName,
    'selectedTime': selectedTime,
    'createdAt': DateTime.now(),
  });

  return docRef.id;
}

Future<List<Map<String, dynamic>>> fetchUserReminders(String uid) async {
  final snapshot = await _fireStore
      .collection('collection_reminders')
      .doc(uid)
      .collection('reminders')
      .get();

  return snapshot.docs.map((doc) {
    final data = doc.data();
    return {
      'reminderName': data['reminderName'],
      'moduleName': data['moduleName'],
      'selectedTime': data['selectedTime'],
      'createdAt': data['createdAt']
    };
  }).toList();
}

Future<void> saveCategoryDescriptionData(
    String collectionName, Map<String, dynamic> data) async {
  final uid = _auth.currentUser?.uid;
  if (uid == null) return;
  try {
    final docRef = await FirebaseFirestore.instance
        .collection(collectionName)
        .doc(uid)
        .set(data, SetOptions(merge: true));
  } catch (e) {
    throw 'Failed to save: $e';
  }
}

Future<Map<String, dynamic>?> fetchCategoryDescriptionData(
    String collectionName, String userId) async {
  try {
    final snapshot = await FirebaseFirestore.instance
        .collection(collectionName)
        .doc(userId)
        .get();
    if (snapshot.exists) {
      final data = snapshot.data();
      if (data != null) {
        data['doc_id'] = snapshot.id; // include doc ID inside the returned map
        return data;
      }
    }
  } catch (e) {
    print('Error fetching worksheet data: $e');
  }
  return null;
}

Future<void> saveSelectionsT2M3S5(
  String collectionName, {
  Map<int, String>? questions,
  Map<int, String>? answers,
  String? singleQuestion,
  String? singleAnswer,
}) async {
  final uid = _auth.currentUser?.uid;
  if (uid == null) return;
  try {
    Map<String, dynamic> updateData = {};

    // Store single question-answer if provided
    if (singleQuestion != null && singleAnswer != null) {
      updateData['common_question'] = singleQuestion;
      updateData['entered_answer'] = singleAnswer;
    }
    // Dynamically add questions and answers (q1, a1, q2, a2...)
    if (questions != null && answers != null) {
      questions.forEach((index, question) {
        updateData['q$index'] = question;
        updateData['a$index'] = answers[index] ?? "";
      });
    }
    final docRef = await FirebaseFirestore.instance
        .collection(collectionName)
        .doc(uid)
        .set(updateData, SetOptions(merge: true));
    showSnackbar("Success", "Selection saved");
  } catch (e) {
    showSnackbar("Failed", "Failed to save selections");
  }
}

Future<Map<String, dynamic>?> loadPreviousSelections(
    String collectionName, String userId) async {
  try {
    final snapshot = await FirebaseFirestore.instance
        .collection(collectionName)
        .doc(userId)
        .get();
    if (snapshot.exists) {
      final data = snapshot.data();
      if (data != null) {
        data['doc_id'] = snapshot.id; // include doc ID inside the returned map
        return data;
      }
    }
  } catch (e) {
    print('Error fetching worksheet data: $e');
  }
  return null;
}

Future<void> savePromptEntry(
    String collectionName, Map<String, dynamic> data) async {
  try {
    String userId = FirebaseAuth.instance.currentUser?.uid ?? "";
    if (userId.isEmpty) {
      print("User not logged in!");
      return;
    }
    CollectionReference promptCollection = FirebaseFirestore.instance
        .collection(collectionName)
        .doc(userId)
        .collection('prompts');

    // Save the data properly
    await promptCollection.doc().set(data);

    print("Prompt saved successfully!");
  } catch (e) {
    print("Error saving prompt: $e");
  }
}

Future<List<Map<String, dynamic>>> fetchPromptsData(
    String collectionName, String userId) async {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<Map<String, dynamic>> prompts = [];
  try {
    QuerySnapshot querySnapshot = await _firestore
        .collection(collectionName)
        .doc(userId)
        .collection('prompts')
        .get();

    for (var doc in querySnapshot.docs) {
      prompts.add(doc.data() as Map<String, dynamic>);
    }
    print("Fetched moods: $prompts");
  } catch (e) {
    print("Error saving mood: $e");
  }
  return prompts;
}

Future<void> saveVideoPlaybackTime({
  required String videoTitle, // e.g., "Understanding Emotions"
  required String videoId, // e.g., "6IATiVQ1u58"
  required int playedSeconds,
  required String screenName,
}) async {
  final String? userId = FirebaseAuth.instance.currentUser?.uid;
  if (userId == null) {
    print("User not logged in!");
    return;
  }

  try {
    await FirebaseFirestore.instance
        .collection('videoTracker')
        .doc(userId)
        .collection("playbackSessions")
        .add({
      'videoId': videoId,
      'videoTitle': videoTitle,
      'playedSeconds': playedSeconds,
      'watchedAt': DateTime.now(), // Local device time
      'screen': screenName,
      'timestamp': FieldValue.serverTimestamp(), // Server time
    });

    print("Playback time saved successfully!");
  } catch (e) {
    print("Error saving video playback time: $e");
  }
}

// Future<void> savePromptEntry(
//     String collectionName, Map<String, dynamic> data) async {
//   final uid = _auth.currentUser?.uid;
//   if (uid == null) return;
//   try {
//     final docRef = await FirebaseFirestore.instance
//         .collection(collectionName)
//         .doc(uid)
//         .set(data, SetOptions(merge: true));
//   } catch (e) {
//     'Failed to save: $e';
//   }
// }

// Future<Map<String, dynamic>?> fetchPromptsData(
//     String collectionName, String userId) async {
//   try {
//     final snapshot = await FirebaseFirestore.instance
//         .collection(collectionName)
//         .doc(userId)
//         .get();
//     if (snapshot.exists) {
//       final data = snapshot.data();
//       if (data != null) {
//         data['doc_id'] = snapshot.id; // include doc ID inside the returned map
//         return data;
//       }
//     }
//   } catch (e) {
//     print('Error fetching worksheet data: $e');
//   }
//   return null;
// }
