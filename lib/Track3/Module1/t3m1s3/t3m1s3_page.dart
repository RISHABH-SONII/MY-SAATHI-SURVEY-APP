import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module1/t3m1s3/t3m1s3_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T3m1s3 extends StatelessWidget {
  T3m1s3({super.key});

  final T3m1s3Controller controller = Get.put(T3m1s3Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Understanding Emotions",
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
              Get.toNamed(Routes.t3M1S4);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ContentProvider(
                content:
                    "Today, we can start at the very beginning: awareness and recognition of emotions. Think of emotions as signals, much like traffic lights. They’re there to tell you something—to stop, to slow down, or to move forward. But for these signals to help you, you first need to notice them and understand what they mean. For a lot of us, we know we are feeling ‘something’- but are not aware of how to verbalize it, or really even know what exactly we are feeling., or how we are feeling it. Let’s learn that."),
          ],
        ),
      ),
    );
  }
}
