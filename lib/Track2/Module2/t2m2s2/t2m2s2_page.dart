import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module2/t2m2s2/t2m2s2_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m2s2 extends StatelessWidget {
  T2m2s2({super.key});

  final T2m2s2Controller controller = Get.put(T2m2s2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Activity Monitoring",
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
              Get.toNamed(Routes.t2M2S3);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                  content:
                      "In activity monitoring, you keep a detailed log of what you are doing daily. There’s no need to get conscious of it- it's supposed to catch your natural flow of things you do throughout the day. It is not a diet or routine that you need to get ahead of."),
              10.kh,
              const ContentProvider(
                content:
                    "It's great if you can do this hour by hour, but no pressure! Try to log in your activities atleast twice/thrice a day. Be honest to yourself about the things you have done- a digital intervention can't judge you like other humans might ;) We know it's a bit homework-y, but it will help in the long run!",
              ),
              10.kh,
              const ContentProvider(
                content: "here is an example of how it looks like:",
              ),
              20.kh,
              ColorFiltered(
                colorFilter: const ColorFilter.matrix(<double>[
                  0.2126, 0.7152, 0.0722, 0, 0, // Red channel
                  0.2126, 0.7152, 0.0722, 0, 0, // Green channel
                  0.2126, 0.7152, 0.0722, 0, 0, // Blue channel
                  0, 0, 0, 1, 0, // Alpha channel
                ]),
                child: Image.asset(
                  "assets/images/activityTrackerImage.jpg",
                  scale: 0.25,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
