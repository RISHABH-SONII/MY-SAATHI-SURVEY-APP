import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/short_term_goals/shortTermGoals_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class ShortTermGoals extends StatelessWidget {
  ShortTermGoals({super.key});

  final ShortTermGoalsController controller =
      Get.put(ShortTermGoalsController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText:
              "Taking Small Steps to Make Progress on Long-Term Projects",
          isArrowBack: true,
         
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content:
                    "Taking Small Steps to Make Progress on Long-Term Projects",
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
                    "Breaking large projects into manageable tasks reduces overwhelm and fosters consistency.",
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

  // Widget _bullet(String label) {
  //   return Row(
  //     children: [
  //       const ContentProvider(
  //         content: "•",
  //         fontSize: 25,
  //         isBold: true,
  //       ),
  //       5.kw,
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
          content: "A) Clarify the Long-Term Goal",
        ),
        5.kh,
        _bulletPointMaker("",
            "My big project or goal:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.longTermGoalController,
          onChanged: (value) => controller.longTermGoalController.text = value,
        ),
        5.kh,
        _bulletPointMaker("Why it matters to me",
            "(list a few reasons):",
            isDot: true,isSpace: true),
        5.kh,
        CommonTextField(
          controller: controller.goalReasonsController,
          onChanged: (value) => controller.goalReasonsController.text = value,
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
          content: "B) Identify Milestones",
        ),
        5.kh,
        const ContentProvider(
          content:
              "What are the major checkpoints on the way to completing this goal?",
        ),
        5.kh,
        CommonTextField(
          controller: controller.milestonesController,
          onChanged: (value) => controller.milestonesController.text = value,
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
          content: "C) Set Mini-Deadlines",
        ),
        5.kh,
        const ContentProvider(
          content:
              "Choose deadlines for each milestone (and even for smaller tasks, if you like).",
        ),
        10.kh,
        const ContentProvider(
          content: "Milestone",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.miniMilestoneController,
          onChanged: (value) => controller.miniMilestoneController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Deadline1",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.miniDeadlineController1,
          onChanged: (value) => controller.miniDeadlineController1.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Deadline2",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.miniDeadlineController2,
          onChanged: (value) => controller.miniDeadlineController2.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Deadline3",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.miniDeadlineController3,
          onChanged: (value) => controller.miniDeadlineController3.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "Deadline4",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.miniDeadlineController4,
          onChanged: (value) => controller.miniDeadlineController4.text = value,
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
          content: "D) Track Progress",
        ),
        5.kh,
        const ContentProvider(
          content:
              "Consider keeping a simple chart or checklist. Write one example below.",
        ),
        5.kh,
        _bulletPointMaker("",
            "Tracking Method:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.trackingMethodController,
          onChanged: (value) => controller.trackingMethodController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Frequency (daily, weekly, etc.):",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.trackingFrequencyController,
          onChanged: (value) => controller.trackingFrequencyController.text = value,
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
          content: "E) Evaluate and Adjust  ",
        ),
        5.kh,
        const ContentProvider(
          content:
              "Reflect weekly: Did you meet your mini-deadlines? If not, why?",
        ),
        5.kh,
        _bulletPointMaker("",
            "Successes:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.successesController,
          onChanged: (value) => controller.successesController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Obstacles:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.obstaclesController,
          onChanged: (value) => controller.obstaclesController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Adjustments:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.adjustmentsController,
          onChanged: (value) => controller.adjustmentsController.text = value,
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
