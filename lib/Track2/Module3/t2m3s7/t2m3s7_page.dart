import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s7/t2m3s7_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m3s7 extends StatelessWidget {
  T2m3s7({super.key});

  final T2m3s7Controller controller = Get.put(T2m3s7Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Pleasure and Mastery",
        isArrowBack: true,
        actionIconName: Icons.home,
        actionOnTap: () {
          Get.offAllNamed(Routes.dashBoardScreen);
        },
        actionIconName2: Icons.help,
        actionOnTap2: () {
          MyFunctions.openWhatsApp(
            phoneNumber: "919674308981",
            // Use country code + number (no '+' sign)
            message:
                "Hi, I'm facing an issue with the app. Could you please help me resolve it?",
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t2M3S8);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                  content:
                      "Okay! Keeping this in mind, we will now schedule activities that align with your values in general and also gives you Pleasure and Mastery points."),
              10.kh,
              const HeadingProvider(
                content: "What are Pleasure and Mastery Points?",
                fontSize: 15,
              ),
              10.kh,
              const ContentProvider(
                isRichText: true,
                richTextSegments: [
                  {
                    "So when you’re depressed, it can be easy to lose track of any positive or fulfilling moments in your day. In module two, we saw how we identify \"UP\" activities. Let's take that forward ":
                        false
                  },
                  {
                    "by scoring ( e.g.- 1 to 10) how much you enjoyed an UP activity (pleasure) and how accomplished it made you feel (mastery). Doing this, you can clearly see which actions brighten your mood, even slightly, and give you a sense of achievement. ":
                        true
                  },
                  {
                    "The activities can either be just for fun or something you want to accomplish too. They don't always have to be both. However, you will see most times they go together.":
                        false
                  },
                ],
              ),
              10.kh,
              const ContentProvider(
                content:
                    "Here are some pre-made activities that target these areas if you are looking for inspiration. You can ofcourse come up with your own activities ( which also aligns with the value you want to focus on currently) and rate accordingly after doing it!",
              ),
              10.kh,
              CommonButton(
                btnText: "FUN ACTIVITIES CATALOGUE",
                onTap: () {
                  Get.toNamed(Routes.pdfViewer, arguments: {
                    "appBarTittle": "FUN ACTIVITIES CATALOGUE",
                    "url":
                        "https://firebasestorage.googleapis.com/v0/b/motioncubestudio-94064.appspot.com/o/pdfs%2FFun%20Activities%20catalogue.pdf?alt=media&token=397ee561-e121-4537-8ad1-86c979e63bda"
                  });
                },
              ),
              10.kh,
              CommonButton(
                btnText: "MASTERY ACTIVITIES CATALOGUE ",
                onTap: () {
                  Get.toNamed(Routes.pdfViewer, arguments: {
                    "appBarTittle": "MASTERY ACTIVITIES CATALOGUE",
                    "url":
                        "https://firebasestorage.googleapis.com/v0/b/motioncubestudio-94064.appspot.com/o/pdfs%2F_MASTERY%20ACTIVITIES%20CATALOGUE%20.pdf?alt=media&token=27a90a9b-2e48-4af5-9585-fc28101087e4"
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
