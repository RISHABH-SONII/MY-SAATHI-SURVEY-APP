import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module1/t2m1s3/t2m1s3_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';

class T2m1s3 extends StatelessWidget {
  T2m1s3({super.key});

  final T2m1s3Controller controller = Get.put(T2m1s3Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "What are Vicious Cycles?",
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
              Get.toNamed(Routes.t2M1S4);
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
              isRichText: true,
              richTextSegments: [
                {"In this module, you’ll ": false},
                {"uncover ": true},
                {
                  "how one rough experience or negative event can trigger a ":
                      false
                },
                {"first vicious cycle ": true},
                {"of depression, which can then snowball into another ": false},
                {"vicious cycle— ": true},
                {
                  "piling on more stress and intensifying your low mood. And it keeps on going. By mapping out these cycles, you’ll see exactly where you can make small changes to stop things from spiraling. Awareness is the first weapon you have to arm yourself with.":
                      false
                },
              ],
            ),
          ],
        ),
      ),
    );
  }
}
