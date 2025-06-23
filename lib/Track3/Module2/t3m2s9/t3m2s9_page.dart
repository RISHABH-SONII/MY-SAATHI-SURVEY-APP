import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track3/Module2/t3m2s9/t3m2s9_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T3m2s9 extends StatelessWidget {
  T3m2s9({super.key});

  final T3m2s9Controller controller = Get.put(T3m2s9Controller());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Widening you window Tolerance",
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
            onTap: () async{
              if (controller.userId != null &&
                  controller.activityDocRef != null) {
                await controller.screenTimeService
                    .logScreenExit(activityDocRef: controller.activityDocRef!);
                Get.toNamed(Routes.t3M2S10);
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
                        "For short -term emotional regulation on the spot, you might want to choose a short activity that you can do right now ( or anytime later today )."),
                20.kh,
                CommonButton(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2.5),
                  btnText:
                      "Immediate activities - for when you're actively overwhelmed",
                  onTap: () {
                    Get.toNamed(Routes.selfSoothingActivities,arguments: "Immediate Activities");
                  },
                ),
                5.kh,
                CommonButton(
                  btnText:
                      "Later activities- for when you're anticipating stress",
                  onTap: () {
                    Get.toNamed(Routes.selfSoothingActivities,arguments: "Later Activities");
                  },
                ),
                5.kh,
                CommonButton(
                  btnText:
                  "Daily activities - for self soothing habits.",
                  onTap: () {
                    Get.toNamed(Routes.selfSoothingActivities,arguments: "Daily Activities");
                  },
                ),
                // 10.kh,
                // const ContentProvider(
                //   content: "Activities you personally want to write and do:",
                // ),
                // 10.kh,
                // CommonTextField(
                //   controller: controller.s9TextController,
                // )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
