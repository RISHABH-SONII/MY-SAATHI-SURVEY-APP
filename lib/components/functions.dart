import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:intl/intl.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:url_launcher/url_launcher.dart';

class MyFunctions {
  static Future<bool> isConnected() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult == ConnectivityResult.none) {
      return false;
    }

    // Check actual internet access by pinging Google
    try {
      final result = await InternetAddress.lookup('example.com'); // or google.com
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (_) {
      return false;
    }
  }

  static Future<void> openWhatsApp({required String phoneNumber, String? message}) async {
    final uri = Uri.parse("https://wa.me/$phoneNumber?text=${Uri.encodeComponent(message ?? '')}");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      showSnackbar("Error", "Could not launch WhatsApp");
    }
  }

  static String getFormattedToday() {
    DateTime now = DateTime.now();

    // Get day with ordinal suffix (e.g., 1st, 2nd, 3rd, 4th...)
    int day = now.day;
    String suffix;
    if (day >= 11 && day <= 13) {
      suffix = "th";
    } else {
      switch (day % 10) {
        case 1:
          suffix = "st";
          break;
        case 2:
          suffix = "nd";
          break;
        case 3:
          suffix = "rd";
          break;
        default:
          suffix = "th";
      }
    }

    String formattedDay = "$day$suffix";
    String formattedMonth = DateFormat('MMM').format(now); // Mar
    String formattedTime = DateFormat('hh:mm a').format(now); // 05:54 PM

    return "$formattedDay $formattedMonth, $formattedTime";
  }

  Future<void> getFCMToken() async {
    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM Token: $token");

    // Save or send to your server if needed
  }
}
