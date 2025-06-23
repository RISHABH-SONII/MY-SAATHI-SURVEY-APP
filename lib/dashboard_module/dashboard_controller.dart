import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/dashboard_module/pages/home_module/home_page.dart';
import 'package:research_app/dashboard_module/pages/journaling_module/journaling_page.dart';
import 'package:research_app/dashboard_module/pages/mood_tracker/moodTrackerPage/moodTracker_page.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/notification_handler.dart';
import 'package:research_app/utils/user_preferences.dart';
import 'pages/goal_module/goals_screen_page.dart';
import 'pages/reminder_module/reminder_screen_page.dart';

class DashboardController extends GetxController {
  RxString appVersion = "Loading...".obs;
  var currentIndex = 0.obs;
  final List<Widget> screens = [
    HomePage(),
    MoodTrackerPage(),
    ReminderScreenPage(),
    GoalsPage(),
    JournalingPage(),
  ];

  @override
  void onInit() {
    super.onInit();
    getAppVersion();
    currentIndex.value = 0;

    // FCM setup
    NotificationHandler.getToken();
    NotificationHandler.firebaseMessaging.requestPermission();

    _updateFcmToken(); // ✅ Update FCM token in Firestore

    // Listen for new messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Message received: ${message.data}');
      print('Notification part: ${message.notification?.title}');

      if (message.notification != null) {
        NotificationHandler.showLocalNotification(
          message.notification!.title,
          message.notification!.body,
        );
      }
    });

    // When app is opened via notification
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('Message clicked! ${message.messageId}');
    });

    // When app is opened from terminated state
    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      if (message != null && message.notification != null) {
        print('Message initialMessage: ${message.toMap()}');
        NotificationHandler.showLocalNotification(
          message.notification!.title,
          message.notification!.body,
        );
      }
    });
  }

  Future<void> _updateFcmToken() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) {
        await FirebaseFirestore.instance.collection('users').doc(user.uid).update({
          'fcmToken': token,
        });
        print('FCM token updated in Firestore: $token');
      }
    } catch (e) {
      print('Error updating FCM token: $e');
    }
  }


  // void sendManualNotification() {
  //   String title = "Manual Notification";
  //   String body = "This notification was triggered manually.";
  //   NotificationHandler.showLocalNotification(title, body);
  // }

  Future<void> getAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    appVersion.value = packageInfo.version;
  }

  Future<void> logoutUser() async {
    try {
      await UserPref().saveLastVisitedRoute('');
      await UserPref().deleteUserDetails();
      await FirebaseAuth.instance.signOut();
      showSnackbar('Logged-out', 'Logout successfully');
      Get.offAllNamed(Routes.login);
    } catch (e) {
      print('Error during logout: $e');
      showSnackbar('Logout Error', 'Failed to logout: ${e.toString()}');
    }
  }

  Future<void> deleteUser() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;

      if (user != null) {
        print("Deleting user account: ${user.uid}");

        // Delete Firestore document
        await FirebaseFirestore.instance.collection('users').doc(user.uid).delete();

        // Delete Firebase user (must be signed in)
        await user.delete();

        // Sign out and clear prefs
        await FirebaseAuth.instance.signOut();
        await UserPref().saveLastVisitedRoute('');
        await UserPref().deleteUserDetails();

        Get.offAllNamed(Routes.login);
        showSnackbar("Success", "Account deleted successfully");
      } else {
        showSnackbar("Error", "No user is currently signed in");
      }
    } on FirebaseAuthException catch (e) {
      if (e.code == 'requires-recent-login') {
        showSnackbar("Error", "Please log in again to delete your account.");
      } else {
        showSnackbar("Error", e.message ?? "Something went wrong");
      }
    } catch (e) {
      showSnackbar("Error", "An unexpected error occurred");
    }
  }
}
