import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/user_preferences.dart';

class WelcomeScreenController extends GetxController{
  String? userId = FirebaseAuth.instance.currentUser?.uid;
  TextEditingController nameController = TextEditingController();

  @override
  void onInit() async{
    super.onInit();
  }

  Future<void> addNickNameToSireStore() async{
    String name = nameController.text.trim();
    try{
      if (userId != null && name.isNotEmpty) {
        await FirebaseFirestore.instance
            .collection('users')
            .doc(userId)
            .update({'nick_name': name});
        UserPref().saveNickName(name);
        showSnackbar("Great", "Let's begin the journey $name");
        Get.offAllNamed(Routes.greetings);
      } else {
        showSnackbar("Name required", "Please enter your name");
      }
    } catch (e) {
      showSnackbar("Something went wrong", "An unexpected error occurred");
      print("Nick name not updated: ${e.toString()}");
    }
  }
}