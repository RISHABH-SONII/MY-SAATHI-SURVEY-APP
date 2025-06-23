import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/user_preferences.dart';
class LoginController extends GetxController {
  TextEditingController userEmailController = TextEditingController();
  TextEditingController   passwordController = TextEditingController();
  var showLoader = false.obs;
  var showPassword = true.obs;
  FirebaseAuth auth = FirebaseAuth.instance;
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  // var isEmailValid = false.obs;

  // var emailError = RxString('');
  // var passwordError = RxString('');

  final RegExp _emailRegExp = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  bool isValidEmail(String email) {
    return _emailRegExp.hasMatch(email);
  }




  Future<void> verifyAndLogin() async {
    if (showLoader.value) return;
    bool hasConnection = await MyFunctions.isConnected();

    if (userEmailController.text.isEmpty) {
      showSnackbar("Email Required", "Field can't be empty");
      return;
    }

    if (!isValidEmail(userEmailController.text)) {
      showSnackbar("Invalid Email", "Enter valid email");
      return;
    }

    if (passwordController.text.isEmpty) {
      showSnackbar("Password Required", "Field can't be empty");
      return;
    }

    if (passwordController.text.length < 8) {
      showSnackbar("Invalid Password", "Minimum password length is 8 characters");
      return;
    }

    if (!hasConnection) {
      showSnackbar("No Internet", "Check your connection and try again");
      return;
    }

    await login(userEmailController.text.trim(), passwordController.text.trim());
  }

  Future<void> login(String email, String password) async {
    try {
      showLoader.value = true;
      final userCredential = await auth
          .signInWithEmailAndPassword(email: email, password: password)
          .timeout(const Duration(seconds: 60));

      final user = userCredential.user;

      if (user != null) {
        final idToken = await user.getIdToken();
        await fetchUserData(user.uid, idToken!);
      } else {
        await UserPref().deleteUserDetails();
        showSnackbar("Login Failed", "Something went wrong, please try again.");
      }
    } on TimeoutException catch (_) {
      showSnackbar("Timeout", "Connection timed out. Please check your internet.");
    } on FirebaseAuthException catch (e) {
      String errorMessage;
      switch (e.code) {
        case 'user-not-found':
          errorMessage = 'No user found with this email.';
          break;
        case 'wrong-password':
          errorMessage = 'Incorrect password.';
          break;
        case 'invalid-email':
          errorMessage = 'Invalid email format.';
          break;
        case 'user-disabled':
          errorMessage = 'This account has been disabled.';
          break;
        case 'invalid-credential':
          errorMessage = 'Invalid credentials. Please check your email or password.';
          break;
        default:
          errorMessage = e.message ?? 'Login failed. Please try again.';
      }
      showSnackbar("Login Failed", errorMessage);
      print("Login error: ${e.message}");
    } catch (e) {
      showSnackbar("Error", "Something went wrong. Please try again.");
    } finally {
      showLoader.value = false;
    }
  }

  Future<void> fetchUserData(String uid, String idToken) async {
    try {
      final doc = await firestore.collection('users').doc(uid).get();

      if (doc.exists) {
        final userData = doc.data()!;
        await UserPref().saveUserName(userData['name']);
        await UserPref().setUserEmail(userData['email']);
        await UserPref().setToken(idToken);

        final nickName = userData['nick_name']?.toString();
        if (nickName != null && nickName.isNotEmpty) {
          await UserPref().saveNickName(nickName);
          Get.offNamed(Routes.dashBoardScreen);
        } else {
          Get.offNamed(Routes.welcome);
        }

        print("Fetched user data: $userData");
      } else {
        await UserPref().deleteUserDetails();
        showSnackbar("Error", "User data not found");
      }
    } catch (e) {
      print("Error fetching user data: $e");
      showSnackbar("Error", "Failed to fetch user data");
    }
  }


  void changeShowPasswordStatus() {
    showPassword.value = !showPassword.value;
  }
}
