import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module2/t2m2s4/t2m2s4_controller.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/activity_tracker.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/firebase/firebase_utils.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class T2m2s4 extends StatelessWidget {
  T2m2s4({super.key});

  final T2m2s4Controller controller = Get.put(T2m2s4Controller());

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
          btnText: "I'm finished for today!",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t2M2S5);
            }
            else{
              showSnackbar("Failed", "Something went wrong");
            }
          },
        ),
      ),
      floatingActionButton: Obx(() {
        final parsedTodayDate = DateTime.tryParse(controller.todayDate.value);
        if (parsedTodayDate == null) {
          return const SizedBox();
        }
        return SizedBox(
            width: 50,
            child: parsedTodayDate.isBefore(controller.nowDate)
                ? const SizedBox()
                : CommonButton(
                    btnText: "+",
                    fontSize: 20,
                    onTap: () {
                      showDialog<void>(
                        barrierColor: Colors.black.withOpacity(0.7),
                        barrierDismissible: false,
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            actionsAlignment: MainAxisAlignment.end,
                            title: const ContentProvider(
                              content: 'Add a new activity',
                              fontSize: 20,
                              isBold: true,
                              align: TextAlign.center,
                            ),
                            content: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const CustomDivider(),
                                15.kh,
                                const ContentProvider(
                                  content: "Select time",
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                                2.kh,
                                CommonTextField(
                                  hintText: "e.g-8:00 PM",
                                  onTap: () {
                                    controller.selectTime(context);
                                  },
                                  isReadOnly: true,
                                  controller: controller.timerController,
                                ),
                                20.kh,
                                const ContentProvider(
                                  content: "Activity",
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                                2.kh,
                                CommonTextField(
                                  hintText: "Got ready for college",
                                  controller: controller.activityController,
                                ),
                              ],
                            ),
                            actions: <Widget>[
                              TextButton(
                                style: TextButton.styleFrom(
                                  textStyle: const TextStyle(
                                      color: themeColor,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15),
                                ),
                                child: const Text('Back'),
                                onPressed: () {
                                  controller.timerController.clear();
                                  controller.activityController.clear();
                                  Get.back();
                                },
                              ),
                              TextButton(
                                style: TextButton.styleFrom(
                                  textStyle: const TextStyle(
                                      color: themeColor,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 15),
                                ),
                                child: const Text('Add'),
                                onPressed: () async {
                                  await activityMonitor(
                                    controller.userId!,
                                    controller.todayDate.value.toString(),
                                    controller.selectedTime.toString(),
                                    controller.activityController.text,
                                    "track-2",
                                    "module-2",
                                    "screen-4",
                                    controller.position.value,
                                  );
                                  controller
                                      .checkActivityUpdate(); // 💡 this will refresh the UI!
                                  Get.back();
                                },
                              ),
                            ],
                          );
                        },
                      );
                    },
                    padding: EdgeInsets.zero,
                  ));
      }),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const ContentProvider(
                content:
                    "Now, you can start logging in what you're doing with your time and try ldentifying which activities helped you to feel more positive (“UP” activities) and which led to feeling down (“DOWN” activities).",
                isBold: true,
                color: Colors.black,
                fontSize: 15,
              ),
              20.kh,
              Obx(
                () => ActivityTracker(
                  selectedActivityStates: controller.selectedStates,
                  userId: controller.userId.toString(),
                  screenId: "track-2module-2screen-4",
                  todayDate: controller.todayDate.value.toString(),
                  activityList: controller.activityList.toList(),
                  onMoveUp: (index) {
                    controller.toggleUp(index);
                  },
                  onMoveDown: (index) {
                    controller.toggleDown(index);
                  },
                  onChangeDateDecrease: controller.decreaseDate,
                  onChangeDateIncrease: controller.increaseDate,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
