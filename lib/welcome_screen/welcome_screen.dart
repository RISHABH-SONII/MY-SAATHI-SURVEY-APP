import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';
import 'package:research_app/welcome_screen/welcome_screen_controller.dart';

class WelcomeScreen extends StatelessWidget {
  final WelcomeScreenController controller = WelcomeScreenController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: null,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      const ContentProvider(
                        content: "Welcome\n To MySaathi!",
                        fontSize: 40,
                        color: themeColor,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0,
                      ),
                      10.kh,
                      const CustomDivider(),
                      10.kh,
                      const Padding(
                        padding: EdgeInsets.all(4.0),
                        child: ContentProvider(
                          color: themeColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          letterSpacing: 0,
                          align: TextAlign.justify,
                          content: "We're here to walk with you on your mental health journey. Together, we’ll explore ways to feel better, think clearly, and take gentle steps toward healing.",
                        ),
                      ),
                      10.kh,
                      const ContentProvider(
                        content: "What should we call you?",
                        color: contentTextColor,
                        fontSize: 25,
                        fontWeight: FontWeight.w700,
                      ),
                      const SizedBox(height: 20),
                      CommonTextField(
                        labelText: "Nick name",
                        hintText: "Enter you nick name",
                        controller: controller.nameController,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 300),
                CommonButton(
                    onTap: () async{
                  await controller.addNickNameToSireStore();
                },btnText: "Continue"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
