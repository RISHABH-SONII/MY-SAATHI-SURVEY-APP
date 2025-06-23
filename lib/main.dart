import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/goal_setting_activity/goal_setting_activity_service.dart';
import 'package:research_app/components/reminder_setting_activity/reminder_setting_activity_service.dart';
import 'package:research_app/dashboard_module/dashboard_page.dart';
import 'package:research_app/login_module/login_page.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/notification_handler.dart';
import 'package:research_app/utils/user_preferences.dart';
import 'package:research_app/welcome_screen/welcome_screen.dart';

import 'components/SUD_Scale/sudScale_service.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(SudScaleService()); // or lazyPut if needed
    Get.put(GoalSettingActivityService()); // or lazyPut if needed
    Get.put(ReminderSettingActivityService()); // or lazyPut if needed
  }
}

Future<void> _backgroundHandler(RemoteMessage message) async {
  if(message.notification != null){
    NotificationHandler.showLocalNotification(message.notification!.title,message.notification!.body);
  }
}

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await NotificationHandler.requestPermission();
  NotificationHandler.initLocalNotifications();
  FirebaseMessaging.onBackgroundMessage(_backgroundHandler);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<bool> _shouldAutoLogin() async {
    String? token = await UserPref().getToken();
    print("token under shouldAutoLogin: $token");
    return token?.isNotEmpty ?? false;
  }
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        scaffoldBackgroundColor: scaffoldColor
      ),
      debugShowCheckedModeBanner: false,
      initialBinding: AppBinding(),
      home: FutureBuilder<bool>(
        future: _shouldAutoLogin(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasData && snapshot.data == true) {
            // FutureBuilder doesn't support 'await', so we use another FutureBuilder inside
            return FutureBuilder<String?>(
              future: UserPref().getNickName(),
              builder: (context, nickSnapshot) {
                if (nickSnapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (nickSnapshot.hasData && nickSnapshot.data!.isNotEmpty) {
                  return FutureBuilder<String?>(
                    future: UserPref().getLastVisitedRoute(),
                    builder: (context, routeSnapshot) {
                      if (routeSnapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final lastRoute = routeSnapshot.data;
                      if (lastRoute != null && lastRoute.isNotEmpty) {
                        Future.microtask(() => Get.offAllNamed(lastRoute));
                        return const SizedBox(); // placeholder while redirecting
                      }

                      return DashboardPage(); // fallback to dashboard
                    },
                  );
                } else {
                  return WelcomeScreen(); // replace with your actual welcome screen
                }
              },
            );
          } else {
            return Login();
          }
        },
      ),
      getPages: AppPages.pages,
    );
  }
}
//for generating the sha key SHA-1 , SHA-256
// keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android

//this command makes key.jks file use in place of "your-key-alias" to "key0"
// keytool -genkey -v -keystore key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias your-key-alias



