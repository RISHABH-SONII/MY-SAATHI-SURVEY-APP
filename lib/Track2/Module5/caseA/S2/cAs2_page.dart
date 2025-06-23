import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module5/caseA/S2/cAs2_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class CaS2Page extends StatelessWidget {
  CaS2Page({super.key});

  final CaS2Controller controller = Get.put(CaS2Controller());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: "Maintaining Success",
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
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 7.0),
        child: CommonButton(
          btnText: "Next",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              Map<int, String> selectedAnswers = {};
              int idx = 1;

              for (int index in controller.selectedIndices) {
                selectedAnswers[idx] = controller.buttonList[index];
                idx++;
              }
              print("SingleQuestion : ${controller.screenQuestion}");
              print("User answers : $selectedAnswers");
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!,
                  singleQuestion: controller.screenQuestion,
                answers: selectedAnswers,
                isDifferentQA: true
              );
              Get.toNamed(Routes.caseaScreen3);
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
              ContentProvider(
                content: controller.screenQuestion,
              ),
              10.kh,
              GridView.builder(
                shrinkWrap: true,
                itemCount: controller.buttonList.length,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2.5,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return Obx(() {
                    bool isSelected = controller.selectedIndices.contains(index);

                    return GestureDetector(
                      onTap: () {
                        if (isSelected) {
                          controller.selectedIndices.remove(index); // Deselect
                        } else {
                          controller.selectedIndices.add(index); // Select
                        }
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? themeColor : scaffoldColor,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: isSelected ? Colors.transparent : contentTextColor,
                              blurRadius: 0.5,
                            )
                          ],
                        ),
                        child: ContentProvider(
                          align: TextAlign.center,
                          fontWeight: FontWeight.w400,
                          content: controller.buttonList[index],
                          color: isSelected ? scaffoldColor : contentTextColor,
                        ),
                      ),
                    );
                  });
                },
              ),

              // GridView.builder(
              //   shrinkWrap: true,
              //   itemCount: controller.buttonList.length,
              //   padding: EdgeInsets.zero,
              //   physics: const NeverScrollableScrollPhysics(),
              //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              //     crossAxisCount: 2,
              //     childAspectRatio: 2.5,
              //     crossAxisSpacing: 10,
              //     mainAxisSpacing: 10,
              //   ),
              //   itemBuilder: (context, index) {
              //     return Obx(
              //           () => Container(
              //         alignment: Alignment.center,
              //         width: double.infinity,
              //         padding: const EdgeInsets.symmetric(vertical: 7,horizontal: 10),
              //         decoration: BoxDecoration(
              //             color: controller.isClicked1.value
              //                 ? themeColor
              //                 : scaffoldColor,
              //             borderRadius: BorderRadius.circular(10),
              //             boxShadow: [
              //               BoxShadow(
              //                 color: controller.isClicked1.value
              //                     ? Colors.transparent
              //                     : contentTextColor,
              //                 blurRadius: 0.5,
              //               )
              //             ]
              //         ),
              //         child: ContentProvider(
              //           fontWeight: FontWeight.w400,
              //           content: "a) Out of my Control",
              //           color: controller.isClicked1.value
              //               ? scaffoldColor
              //               : contentTextColor,
              //         ),
              //       ),
              //     );
              //     //   CommonButton(
              //     //   padding:
              //     //       const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              //     //   btnText: controller.buttonList[index],
              //     //   onTap: () {
              //     //
              //     //   },
              //     // );
              //   },
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
