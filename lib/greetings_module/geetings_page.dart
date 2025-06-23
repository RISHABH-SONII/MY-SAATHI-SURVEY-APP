import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/greetings_module/greetings_controller.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class GreetingsScreenPage extends StatelessWidget {
  final GreetingsScreenController controller =
      Get.put(GreetingsScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const CustomAppBar2(titleText: "Let's Begin Your Journey",),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0,vertical: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                children: [
                  Obx(
                        () => ContentProvider(
                      letterSpacing: 0,
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                      color: contentTextColor,
                      content:
                      "Hi there! ${controller.userName.value.capitalizeFirst}! It's good to see you.",
                    ),
                  ),
                  10.kh,
                  const ContentProvider(
                    fontSize: 17,
                    content:
                    "We are glad to see you here . To help you the best, we would like to get to know you a bit more :) for that, we just have a short quiz for you. Just choose whatever resonates the most with you, currently.",
                  )
                ],
              ),
              CommonButton(btnText: "Continue", onTap: () async{
                Get.offNamed(Routes.quiz);
              },),
            ],
          ),
        ));
  }
}
