import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_rounded_date_picker/flutter_rounded_date_picker.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';

import '../routes/appPages.dart';

class SignUpController extends GetxController {
  TextEditingController userNameController = TextEditingController();
  TextEditingController userEmailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController mobileNoController = TextEditingController();
  var showLoader = false.obs;
  var showPassword = true.obs;
  var rememberMe = false.obs;
  var isEmailValid = false.obs;
  var emailError = RxString('');
  var passwordError = RxString('');

  // Regular expression for email validation
  final RegExp _emailRegExp = RegExp(
    r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
  );

  bool isValidEmail(String email) {
    return _emailRegExp.hasMatch(email);
  }

  Future<void> verifyAndSignUp() async {
    if (showLoader.value) return;
    if (userNameController.text.isEmpty) {
      print("Line : 31");
      showSnackbar("Name is required!!", "Field can't be empty");
    } else if (userEmailController.text.isEmpty) {
      print("Line : 34");
      showSnackbar("Email is Required!!", "Field can't be empty");
    } else if (!isValidEmail(userEmailController.text)) {
      print("Line : 37");
      showSnackbar("Invalid Email!!", "Enter valid email");
    } else if (passwordController.text.isEmpty) {
      showSnackbar("Password is Required!!", "Field can't be empty");
    } else if (passwordController.text.length < 8) {
      showSnackbar(
          "Invalid password!!", "Minimum password length is 8 characters");
    } else if (ageController.text.isEmpty) {
      showSnackbar("Age is Required!!", "Please enter your age");
    } else if (mobileNoController.text.isEmpty) {
      showSnackbar("Mobile no. is Required!!", "Please enter your mobile no.");
    } else {
      bool hasConnection = await MyFunctions.isConnected();
      if (!hasConnection) {
        showSnackbar("No Internet!!", "Check your connection and try again");
      } else {
        showLoader.value = true;
        signUp(
          userNameController.text,
          userEmailController.text,
          mobileNoController.text,
          ageController.text,
          passwordController.text,
        );
      }
    }
  }
  Future<void> signUp(
      String userName,
      String userEmail,
      String mobileNo,
      String age,
      String password,
      ) async {
    try {
      bool success = await signUpWithEmailPassword(
        userName,
        userEmail,
        mobileNo,
        age,
        password,
      ).timeout(const Duration(seconds: 15));

      if (success) {
        showSnackbar("Success", "Registered successfully. Please log in.");
        Get.offAllNamed(Routes.login); // Navigation now handled here
      } else {
        showSnackbar("Failed", "Could not register. Please try again.");
      }
    } on TimeoutException {
      showSnackbar("Timeout", "Server took too long to respond.");
    } catch (e) {
      showSnackbar("Error", e.toString());
    } finally {
      showLoader.value = false;
    }
  }

  void changeShowPasswordStatus() {
    showPassword.value = !showPassword.value;
  }

  Future<void> selectCustomDate(BuildContext context) async {
    DateTime? pickedDate = await showRoundedDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1920),
      lastDate: DateTime(2026),
      borderRadius: 16,
      textNegativeButton: "Cancel",
      textPositiveButton: "Confirm",
      // textActionButton: "Today",
      styleDatePicker: MaterialRoundedDatePickerStyle(
        backgroundPicker: scaffoldColor,
        backgroundHeader: themeColor,
        backgroundActionBar: themeColor,
        textStyleButtonNegative: const TextStyle(color: scaffoldColor,fontWeight: FontWeight.w600,fontSize: 15),
        textStyleButtonPositive: const TextStyle(color: scaffoldColor,fontWeight: FontWeight.w600,fontSize: 15),
        textStyleDayButton: const TextStyle(fontSize: 20, color: Colors.white),
        textStyleYearButton: const TextStyle(fontSize: 18, color: Colors.white),
        textStyleDayHeader: const TextStyle(fontSize: 16, color: themeColor),
        textStyleCurrentDayOnCalendar: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.red,
        ),
        textStyleDayOnCalendar: const TextStyle(fontSize: 18, color: Colors.black),
        textStyleDayOnCalendarSelected: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        decorationDateSelected: const BoxDecoration(
          color: themeColor,
          shape: BoxShape.circle,
        ),
      ),
    );

    if (pickedDate != null) {
      String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
      ageController.text = formattedDate;
    }
  }
}
