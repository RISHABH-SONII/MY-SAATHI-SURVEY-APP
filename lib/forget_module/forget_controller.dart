import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class ForgetController extends GetxController{
  TextEditingController emailController = TextEditingController();
  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }

  final RegExp _emailRegExp = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  bool isValidEmail(String email) {
    return _emailRegExp.hasMatch(email);
  }

  Future<void> verifyAndLogin(String email) async {
    if (email.isEmpty) {
      showSnackbar("Email Required", "Field can't be empty");
    } else if (!isValidEmail(email)) {
      showSnackbar("Invalid Email", "Enter valid email");
    }  else {
      bool hasConnection = await MyFunctions.isConnected();
      if (!hasConnection) {
        showSnackbar("No Internet", "Check your connection and try again");
      } else {
        // Get.toNamed(Routes.homePage);
        passwordReset(email);
      }
    }
  }

  Future passwordReset(String email) async {
    try{
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      showSnackbar("Sent", "Password reset link sent! Check Your Email");
      Get.offNamed(Routes.login);
    }on FirebaseAuthException catch (e) {
      showSnackbar("Failed to send", "Something went wrong");
    }
  }
}