import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/Track2/Module3/t2m3s10/t2m3s10_controller.dart';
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

class T2m3s10 extends StatelessWidget {
  T2m3s10({super.key});

  final T2m3s10Controller controller = Get.put(T2m3s10Controller());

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
          btnText: "I'm finished for today!",
          onTap: () async {
            if (controller.userId != null &&
                controller.activityDocRef != null) {
              await controller.screenTimeService
                  .logScreenExit(activityDocRef: controller.activityDocRef!);
              Get.toNamed(Routes.t2M3S11);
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
                            content: SingleChildScrollView(
                              child: Column(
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
                                  20.kh,
                                  const ContentProvider(
                                    content: "Pleasure",
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  2.kh,
                                  DropdownButtonFormField<int>(
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 8),
                                    ),
                                    hint: const Text("Select value (0–10)"),
                                    value: controller.pleasureValue.value,
                                    items: List.generate(11, (index) => index)
                                        .map((value) => DropdownMenuItem(
                                              value: value,
                                              child: Text(value.toString()),
                                            ))
                                        .toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        controller.pleasureValue.value = value;
                                      }
                                    },
                                  ),
                                  20.kh,
                                  const ContentProvider(
                                    content: "Mastery",
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  2.kh,
                                  DropdownButtonFormField<int>(
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 8),
                                    ),
                                    hint: const Text("Select value (0–10)"),
                                    value: controller.masteryValue.value,
                                    items: List.generate(11, (index) => index)
                                        .map((value) => DropdownMenuItem(
                                              value: value,
                                              child: Text(value.toString()),
                                            ))
                                        .toList(),
                                    onChanged: (value) {
                                      if (value != null) {
                                        controller.masteryValue.value = value;
                                      }
                                    },
                                  ),
                                ],
                              ),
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
                                  controller.pleasureValue.value = 0;
                                  controller.masteryValue.value = 0;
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
                                    "module-3",
                                    "screen-10",
                                    controller.position.value,
                                    pleasureValue:
                                        controller.pleasureValue.value,
                                    masteryValue: controller.masteryValue.value,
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
                      "Now try doing it yourself. Schedule some activities , when you are done with the activity, come back and rate it."),
              20.kh,
              Obx(
                () => ActivityTracker(
                  isNumberedActivity: true,
                  userId: controller.userId.toString(),
                  screenId: "track-2module-3screen-10",
                  todayDate: controller.todayDate.value.toString(),
                  activityList: controller.activityList.toList(),
                  onChangePleasure: (index) {
                    showDialog<void>(
                      barrierColor: Colors.black.withOpacity(0.7),
                      barrierDismissible: true,
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          actionsAlignment: MainAxisAlignment.end,
                          title: const ContentProvider(
                            content: 'Update Pleasure/Mastery Values',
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
                                content: "Select New Value To Update",
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                              2.kh,
                              DropdownButtonFormField<int>(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                ),
                                hint: const Text("Select value (0–10)"),
                                value: controller.pleasureValue.value,
                                items: List.generate(11, (index) => index)
                                    .map((value) => DropdownMenuItem(
                                          value: value,
                                          child: Text(value.toString()),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  if (value != null) {
                                    controller.tempPleasure = value;
                                    // controller.pleasureValue.value = value;
                                  }
                                },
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
                                // Navigator.of(context).pop();
                                controller.pleasureValue.value = 0;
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
                              child: const Text('Update'),
                              onPressed: () async {
                                controller.pleasureValue.value =
                                    controller.tempPleasure;
                                await controller.onChangePleasure(index);
                                controller.checkActivityUpdate();
                                controller.pleasureValue.value =
                                    0; // 💡 this will refresh the UI!
                                Get.back();
                              },
                            ),
                          ],
                        );
                      },
                    );
                  },
                  onChangeMastery: (index) {
                    showDialog<void>(
                      barrierColor: Colors.black.withOpacity(0.7),
                      barrierDismissible: true,
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          actionsAlignment: MainAxisAlignment.end,
                          title: const ContentProvider(
                            content: 'Update Pleasure/Mastery Values',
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
                                content: "Select New Value To Update",
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                              2.kh,
                              DropdownButtonFormField<int>(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 8),
                                ),
                                hint: const Text("Select value (0–10)"),
                                value: controller.masteryValue.value,
                                items: List.generate(11, (index) => index)
                                    .map((value) => DropdownMenuItem(
                                          value: value,
                                          child: Text(value.toString()),
                                        ))
                                    .toList(),
                                onChanged: (value) {
                                  if (value != null) {
                                    controller.tempMastery = value;
                                  }
                                },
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
                                // Navigator.of(context).pop();
                                controller.masteryValue.value = 0;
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
                              child: const Text('Update'),
                              onPressed: () async {
                                controller.masteryValue.value =
                                    controller.tempMastery;
                                await controller.onChangeMastery(index);
                                controller.checkActivityUpdate();
                                controller.masteryValue.value =
                                    0; // 💡 this will refresh the UI!
                                Get.back();
                              },
                            ),
                          ],
                        );
                      },
                    );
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
