import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/time_management/timeManagement_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class TimeManagement extends StatelessWidget {
  TimeManagement({super.key});

  final TimeManagementController controller =
      Get.put(TimeManagementController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Managing Your Time Effectively",
          isArrowBack: true,
         
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content: "Managing Your Time Effectively",
                isBold: true,
                fontSize: 17,
              ),
              10.kh,
              const ContentProvider(
                content: "Purpose",
                isBold: true,
                fontSize: 17,
              ),
              10.kh,
              const ContentProvider(
                content:
                    "Good time management helps you prioritize what matters—both work and rest.",
              ),
              10.kh,
              const ContentProvider(
                isBold: true,
                fontSize: 17,
                content: "Worksheet Overview",
              ),
              5.kh,
              ...List.generate(controller.worksheetOverview.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 2.0, top: 10.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${index + 1}. ",
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      Expanded(
                        child: ContentProvider(
                            content: controller.worksheetOverview[index]),
                      )
                    ],
                  ),
                );
              }),
              20.kh,
              const CustomDivider(),
              20.kh,
              _aSection(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _bSection(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _cSection(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _dSection(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _eSection(),
              20.kh,
              CommonButton(
                btnText: "Save Answers",
                onTap: () async {
                  await controller.saveDataToFireStore();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget _bullet(String label, bool? isNextLine) {
  //   return Row(
  //     children: [
  //       Padding(
  //         padding: (isNextLine != null && isNextLine == true)
  //             ? const EdgeInsets.only(bottom: 22.0)
  //             : const EdgeInsets.only(bottom: 3.0),
  //         child: const ContentProvider(
  //           content: "•",
  //           fontSize: 25,
  //           isBold: true,
  //         ),
  //       ),
  //       2.5.kw,
  //       ContentProvider(
  //         content: label,
  //         isBold: true,
  //       ),
  //     ],
  //   );
  // }

  Widget _aSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "A) Analyze Current Time Use",
        ),
        5.kh,
        const ContentProvider(
          content:
              "For one or two days, list your activities and approximate time spent.",
        ),
        5.kh,
        _bulletPointMaker("",
            "Activity Log:",
            isDot: true),
        CommonTextField(
          controller: controller.activityLogController,
          onChanged: (value) => controller.activityLogController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Reflection:",
            isDot: true),
        const ContentProvider(
          content:
          "Which activities took more time than expected?",
        ),
        5.kh,
        CommonTextField(
          controller: controller.reflectionController,
          onChanged: (value) => controller.reflectionController.text = value,
        ),
      ],
    );
  }

  Widget _bSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "B) Set Priorities",
        ),
        5.kh,
        const ContentProvider(
          content:
              "Categorize your tasks into “Must Do,” “Should Do,” and “Want to Do.”",
        ),
        5.kh,
        const ContentProvider(
          content: "Must Do",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.mustDoController,
          onChanged: (value) => controller.mustDoController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Should Do",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.shouldDoController,
          onChanged: (value) => controller.shouldDoController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Want to Do",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.wantToDoController,
          onChanged: (value) => controller.wantToDoController.text = value,
        ),
      ],
    );
  }

  Widget _cSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "C) Choose a Time-Management Technique",
        ),
        5.kh,
        const ContentProvider(
          content:
              "Which method will you try first (Pomodoro, Time Blocking, Eisenhower Matrix, etc.)? You can also integrate them together.",
        ),
        10.kh,
        ...controller.timeManagementTechniques.map((technique) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ContentProvider(
                  content: technique["title"]!,
                  isBold: true,
                ),
                5.kh,
                ContentProvider(
                  content: technique["content"]!,
                ),
              ],
            ),
          );
        }).toList(),
        5.kh,
        const ContentProvider(
          content:
              "You can also use them together – Use the Eisenhower Matrix to prioritize tasks at the beginning of each day or week and applying the Pomodoro Technique to tackle tasks from the Eisenhower Matrix.",
        ),
        5.kh,
        _bulletPointMaker("",
            "Method:",
            isDot: true),
        CommonTextField(
          controller: controller.methodController,
          onChanged: (value) => controller.methodController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "How I’ll implement it:",
            isDot: true),
        CommonTextField(
          controller: controller.implementationController,
          onChanged: (value) => controller.implementationController.text = value,
        ),
      ],
    );
  }

  Widget _dSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "D) Eliminate Distractions",
        ),
        5.kh,
        const ContentProvider(
          content:
              "Common distractions and how to manage them:",
        ),
        5.kh,
        const ContentProvider(
          content: "Distraction:",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.distractionController,
          onChanged: (value) => controller.distractionController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Strategy:",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.strategyController,
          onChanged: (value) => controller.strategyController.text = value,
        ),
      ],
    );
  }

  Widget _eSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "E) Review and Reflect",
        ),
        5.kh,
        const ContentProvider(content: "At the end of the week, evaluate:"),
        _bulletPointMaker("",
            "What worked well?",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.whatWorkedWellController,
          onChanged: (value) => controller.whatWorkedWellController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "What I’ll change next time:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.whatToChangeController,
          onChanged: (value) => controller.whatToChangeController.text = value,
        ),
      ],
    );
  }

  Widget _bullet(String label, {bool isLabelBold = true, bool isDot = true}) {
    return Row(
      children: [
        ContentProvider(
          content: isDot ? "•" : "-",
          fontSize: 25,
          isBold: true,
        ),
        5.kw,
        ContentProvider(
          content: label,
          isBold: isLabelBold,
        ),
      ],
    );
  }

  Widget _bulletPointMaker(String label, String content,
      {bool isLabelBold = false, bool isDot = true,isSpace = false,}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold)),
        Expanded(
          flex: 15,
          child: Padding(
            padding: EdgeInsets.only(top: 8.0,left: isSpace ? 2.0 : 0.0),
            child: ContentProvider(
              isBold: isLabelBold,
              letterSpacing: 0,
              content: content,
            ),
          ),
        ),
      ],
    );
  }
}
