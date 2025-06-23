import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:multi_dropdown/multi_dropdown.dart';
import 'package:research_app/Track1/Module1/t1m1s9/t1m1s9_controller.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/mySnackbar.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

import '../../../appTheme/appColors.dart';

class T1m1s9 extends StatelessWidget {
  T1m1s9({super.key});

  final T1m1s9Controller controller = Get.put(T1m1s9Controller());
  final multiSelectController = MultiSelectController<String>();
  final multiSelectController2 = MultiSelectController<String>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: CustomAppBar2(
          titleText: "Understanding Thought Traps",
          isArrowBack: true,
          actionIconName: Icons.home,
          actionOnTap: () {
            Get.offAllNamed(Routes.dashBoardScreen);
          },
          actionIconName2: Icons.help,
          actionOnTap2: () {
            MyFunctions.openWhatsApp(
              phoneNumber: "919674308981", // Use country code + number (no '+' sign)
              message: "Hi, I'm facing an issue with the app. Could you please help me resolve it?",
            );
          },
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.only(left: 16.0,right: 16.0,bottom: 16.0),
          child: CommonButton(
            btnText: "Next",
            onTap: () async{
              if(controller.userId != null && controller.activityDocRef != null){
                List<String> collectedAnswers = [
                  controller.answer1.text,
                  controller.answer2.text,
                  controller.answer3.text,
                  controller.answer4.text,
                  controller.answer5.text,
                ];

                Map<int, String> questionMap = {};
                Map<int, String> answerMap = {};

                for (int i = 0; i < controller.questions.length; i++) {
                  questionMap[i + 1] = controller.questions[i];
                  answerMap[i + 1] = i < collectedAnswers.length ? collectedAnswers[i] : "";
                }

                await controller.screenTimeService.logScreenExit(
                  activityDocRef: controller.activityDocRef!,
                  questions: questionMap,
                  answers: answerMap,
                );
                // controller.screenTimeService.logScreenExit(controller.userId!, "track-1", "module-1", "screen-10",questions: questionMap,answers: answerMap);
                Get.toNamed(Routes.t1M1S10);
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
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                ContentProvider(
                  content: controller.questions[0],
                ),
                10.kh,
                CommonTextField(controller: controller.answer1,isPadding: false,hintText: "Get assigned a big project at university"),
                10.kh,
                ContentProvider(
                    content: controller.questions[1]),
                10.kh,
                CommonTextField(controller: controller.answer2,isPadding: false,hintText: "I’m definitely going to mess this up. there's no way it's going to be good"),
                10.kh,
                ContentProvider(
                  content: controller.questions[2],
                ),
                10.kh,
                MultiDropdown<String>(
                  controller: multiSelectController,
                  items: controller.thoughtTraps,
                  singleSelect: false,
                  enabled: true,
                  searchEnabled: true,
                  chipDecoration: ChipDecoration(
                    borderRadius: BorderRadius.circular(8), // Slightly increased for better UI
                    backgroundColor: themeColor.withOpacity(0.8),
                    labelStyle: const TextStyle(
                      color: scaffoldColor,
                      fontSize: 13, // Reduced for better alignment
                      fontWeight: FontWeight.w500,
                    ),
                    deleteIcon: const Icon(
                      Icons.cancel,
                      color: scaffoldColor,
                      size: 17, // Adjusted size for better alignment
                    ),
                    wrap: true,
                    runSpacing: 5, // Slightly reduced to minimize extra space
                    spacing: 5,
                    // Adjusted to keep chips aligned well
                  ),
                  fieldDecoration: FieldDecoration(
                    padding: const EdgeInsets.all(10),
                    hintText: 'Select options',
                    hintStyle: const TextStyle(
                      fontStyle: FontStyle.italic,
                        fontSize: 13, fontWeight: FontWeight.w700, color: boxShadowColor),
                    showClearIcon: false,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  dropdownDecoration: const DropdownDecoration(
                    elevation: 5,
                    marginTop: 2,
                    maxHeight: 300,
                  ),
                  dropdownItemDecoration: DropdownItemDecoration(
                    selectedIcon: const Icon(Icons.check_box, color: themeColor),
                    disabledIcon: Icon(Icons.lock, color: Colors.grey.shade300),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select the thought trap';
                    }
                    return null;
                  },
                  onSelectionChange: (selectedItems) {
                    controller.updateSelectedThoughtTraps(selectedItems);

                    // Store selected values as a comma-separated string in answer3
                    controller.answer3.text = selectedItems.join(', ');
                  },
                ),
                10.kh,
                ContentProvider(
                  content:
                  controller.questions[3],
                ),
                10.kh,
                MultiDropdown<String>(
                  controller: multiSelectController2,
                  items: controller.commonFeel, // Make sure this returns `DropdownItem<String>` objects
                  singleSelect: false,
                  enabled: true,
                  searchEnabled: true,
                  chipDecoration: ChipDecoration(
                    borderRadius: BorderRadius.circular(8), // Slightly increased for better UI
                    backgroundColor: themeColor.withOpacity(0.8),
                    labelStyle: const TextStyle(
                      color: scaffoldColor,
                      fontSize: 13, // Reduced for better alignment
                      fontWeight: FontWeight.w500,
                    ),
                    deleteIcon: const Icon(
                      Icons.cancel,
                      color: scaffoldColor,
                      size: 17, // Adjusted size for better alignment
                    ),
                    wrap: true,
                    runSpacing: 5, // Slightly reduced to minimize extra space
                    spacing: 5, // Adjusted to keep chips aligned well
                  ),
                  fieldDecoration: FieldDecoration(
                    padding: const EdgeInsets.all(10),
                    hintText: 'Select options',
                    hintStyle: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontSize: 13, fontWeight: FontWeight.w700, color: boxShadowColor),
                    showClearIcon: false,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  dropdownDecoration: const DropdownDecoration(
                    elevation: 5,
                    marginTop: 2,
                    maxHeight: 300,
                  ),
                  dropdownItemDecoration: DropdownItemDecoration(
                    selectedIcon: const Icon(Icons.check_box, color: themeColor),
                    disabledIcon: Icon(Icons.lock, color: Colors.grey.shade300),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please select a country';
                    }
                    return null;
                  },
                  onSelectionChange: (selectedItems) {
                    controller.updateSelectedCommonFeel(selectedItems);
                    controller.answer4.text = selectedItems.join(', ');
                    debugPrint("OnSelectionChange: $selectedItems");
                  },
                ),
                10.kh,
                ContentProvider(
                  content:
                  controller.questions[4],
                ),
                10.kh,
                CommonTextField(controller: controller.answer5,isPadding: false,hintText: "Avoided starting the project, ended up watching Netflix for hours.",),
                10.kh,
              ],
            ),
          ),
        ),
      ),
    );
  }
}