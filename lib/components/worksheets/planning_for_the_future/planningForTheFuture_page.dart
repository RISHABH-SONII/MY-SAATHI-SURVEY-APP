import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/planning_for_the_future/planningForTheFuture_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class PlanningForTheFuture extends StatelessWidget {
  PlanningForTheFuture({super.key});

  final PlanningForTheFutureController controller =
  Get.put(PlanningForTheFutureController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Planning for the Future",
          isArrowBack: true,
         
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content: "Planning for the Future",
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
                "Creating a clear vision for your future boosts motivation and guides daily choices.",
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
          content: "A) Visualize Your Future Self",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Close your eyes and imagine yourself in 5 years. Describe key aspects below:",
        ),
        5.kh,
        _bulletPointMaker("",
            "My daily routine:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.dailyRoutineController,
          onChanged: (value) => controller.dailyRoutineController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "My interests and strengths:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.interestsStrengthsController,
          onChanged: (value) => controller.interestsStrengthsController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "My values:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.valuesController,
          onChanged: (value) => controller.valuesController.text = value,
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
          content: "B) Explore Different Possibilities",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Name at least two potential paths.",
        ),
        10.kh,
        const ContentProvider(
          content: "1. Path A:",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.pathAController,
          onChanged: (value) => controller.pathAController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "1. Path B:",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.pathBController,
          onChanged: (value) => controller.pathBController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "What might your day-to-day look like for each path?",
        ),
        5.kh,
        _bulletPointMaker("",
            "Path A (typical day):",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.pathADayController,
          onChanged: (value) => controller.pathADayController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Path B (typical day):",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.pathBDayController,
          onChanged: (value) => controller.pathBDayController.text = value,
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
          content: "C) Use Backcasting",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Pick one vision of your future. Work backward to outline steps.",
        ),
        5.kh,
        _bulletPointMaker("",
            "Future Description (e.g.,“In 2029, I am…”):",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.futureDescriptionController,
          onChanged: (value) => controller.futureDescriptionController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "What must happen in 2028?",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.year2028Controller,
          onChanged: (value) => controller.year2028Controller.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "What must happen in 2027?",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.year2027Controller,
          onChanged: (value) => controller.year2027Controller.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "What must happen next year?",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.nextYearController,
          onChanged: (value) => controller.nextYearController.text = value,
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
          content: "D) Identify Resources",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Write down resources (people, websites, clubs, mentors) you can tap into.",
        ),
        2.kh,
        CommonTextField(
          controller: controller.resourcesController,
          onChanged: (value) => controller.resourcesController.text = value,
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
          content: "E) Create a Flexible Timeline",
        ),
        5.kh,
        const ContentProvider(content: "Draft your timeline and note that you can revise it as you learn more."),
        _bulletPointMaker("",
            "Key checkpoints:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.keyCheckpointsController,
          onChanged: (value) => controller.keyCheckpointsController.text = value,
        ),
        5.kh,
        _bulletPointMaker("",
            "Potential adjustments if circumstances change:",
            isDot: true),
        2.kh,
        CommonTextField(
          controller: controller.potentialAdjustmentsController,
          onChanged: (value) => controller.potentialAdjustmentsController.text = value,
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
      {bool isLabelBold = false, bool isDot = true}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold)),
        Expanded(
          flex: 15,
          child: Padding(
            padding: const EdgeInsets.only(top: 8.0),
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
