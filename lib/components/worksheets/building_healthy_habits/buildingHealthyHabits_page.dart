import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/building_healthy_habits/buildingHealthyHabits_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class BuildingHealthyHabits extends StatelessWidget {
  BuildingHealthyHabits({super.key});

  final BuildingHealthyHabitsController controller =
      Get.put(BuildingHealthyHabitsController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Building Healthy Habits",
          isArrowBack: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                align: TextAlign.start,
                content: "Building Healthy Habits (Sleep, Nutrition, etc.)",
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
                    "Healthy daily habits provide a foundation for physical and mental well-being.",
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
                      Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: Text(
                          "${index + 1}. ",
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w600),
                        ),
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

  // Widget _bullet({required String label}) {
  //   return Row(
  //     children: [
  //       const Padding(
  //         padding: EdgeInsets.only(bottom: 2.5),
  //         child: ContentProvider(
  //           content: "•",
  //           fontSize: 25,
  //           isBold: true,
  //         ),
  //       ),
  //       5.kw,
  //       ContentProvider(
  //         content: label,
  //         isBold: true,
  //       )
  //     ],
  //   );
  // }

  Widget _aSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
            isBold: true, content: "A) Assess Current Habits"),
        5.kh,
        _bulletPointMaker("",
            "Sleep:",
            isDot: true),
        CommonTextField(
            controller: controller.sleepHoursController,
            onChanged: (value) => controller.sleepHoursController.text = value,
            // hintText: "Average hours per night"
        ),
        10.kh,
        _bulletPointMaker("",
            "Nutrition:",
            isDot: true),
        CommonTextField(
            controller: controller.nutritionMealsController,
            onChanged: (value) =>
                controller.nutritionMealsController.text = value,
            // hintText: "Typical meals or snacks"
        ),
        10.kh,
        _bulletPointMaker("",
            "Exercise:",
            isDot: true),
        CommonTextField(
            controller: controller.exerciseFrequencyController,
            onChanged: (value) =>
                controller.exerciseFrequencyController.text = value,
            // hintText: "Frequency or type:"
        ),
        20.kh,
        const ContentProvider(
          content: "What’s one area you want to improve first?",
          isBold: true,
        ),
        10.kh,
        CommonTextField(
          controller: controller.improveAreaController,
          onChanged: (value) => controller.improveAreaController.text = value,
        ),
      ],
    );
  }

  Widget _bSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(isBold: true, content: "B) Set Specific Goals"),
        5.kh,
        const ContentProvider(
          content:
              "Use the SMART goals method (Specific, Measurable, Achievable, Relevant, Time-Bound).",
        ),
        10.kh,
        const Align(
          alignment: Alignment.centerLeft,
          child: ContentProvider(
            fontWeight: FontWeight.w500,
            content: "For example,",
          ),
        ),
        10.kh,
        _exampleBuilder(),
        10.kh,
        _bulletPointMaker("",
            "Goal:",
            isDot: true),
        CommonTextField(
          controller: controller.goalController,
          onChanged: (value) => controller.goalController.text = value,
        ),
        10.kh,
        _bulletPointMaker("",
            "Why it matters:",
            isDot: true),
        CommonTextField(
          controller: controller.whyMattersController,
          onChanged: (value) => controller.whyMattersController.text = value,
        ),
      ],
    );
  }

  Widget _cSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(isBold: true, content: "C) Plan Your Routine"),
        5.kh,
        const ContentProvider(
            content:
                "Outline a daily or weekly schedule that supports your goal."),
        10.kh,
        _bulletPointMaker("",
            "Example:",
            isDot: true),
        Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: Column(
            children: [
              _bulletPointMaker("",
                  "Sleep: Lights out by 10:00 pm",
                  isDot: true,bulletColor: boxShadowColor,bulletSize: 20),
              10.kh,
              _bulletPointMaker("",
                  "Nutrition: Add one serving of vegetables at lunch",
                  isDot: true,bulletColor: boxShadowColor,bulletSize: 20),
              10.kh,
              _bulletPointMaker("",
                  "Exercise: 20-minute walk after school, 3x/week",
                  isDot: true,bulletColor: boxShadowColor,bulletSize: 20),
            ],
          ),
        ),
        20.kh,
        _bulletPointMaker("",
            "My Routine:",
            isDot: true),
        CommonTextField(
          controller: controller.routineController,
          onChanged: (value) => controller.routineController.text = value,
        ),
      ],
    );
  }

  Widget _dSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(isBold: true, content: "D) Implement Tracking"),
        5.kh,
        const ContentProvider(
            content: "Track your progress (apps, journal, calendar)."),
        10.kh,
        _bulletPointMaker("",
            "Tracking Method:",
            isDot: true),
        CommonTextField(
          controller: controller.trackingMethodController,
          onChanged: (value) =>
              controller.trackingMethodController.text = value,
        ),
        20.kh,
        _bulletPointMaker("",
            "Frequency:",
            isDot: true),
        CommonTextField(
          controller: controller.trackingFrequencyController,
          onChanged: (value) =>
              controller.trackingFrequencyController.text = value,
        ),
      ],
    );
  }

  Widget _eSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(isBold: true, content: "E) Adjust and Celebrate"),
        10.kh,
        _bulletPointMaker("",
            "What challenges might arise?",
            isDot: true),
        CommonTextField(
          controller: controller.challengesController,
          onChanged: (value) => controller.challengesController.text = value,
        ),
        20.kh,
        _bulletPointMaker("",
            "How I’ll celebrate small wins:",
            isDot: true),
        CommonTextField(
          controller: controller.celebrateWinsController,
          onChanged: (value) => controller.celebrateWinsController.text = value,
        ),
      ],
    );
  }

  Widget _bullet(String label, {bool isLabelBold = true, bool isDot = true, double bulletSize = 25,Color bulletColor = Colors.black}) {
    return Row(
      children: [
        Padding(
          padding: EdgeInsets.only(top: bulletSize < 25 ? 5.0 : 0.0),
          child: ContentProvider(
            content: isDot ? "•" : "-",
            fontSize: bulletSize,
            isBold: true,
            color: bulletColor,
          ),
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
      {bool isLabelBold = false, bool isDot = true,Color bulletColor = Colors.black,double bulletSize = 25}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold,bulletSize: bulletSize,bulletColor: bulletColor)),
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

  Widget _exampleBuilder() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: controller.stepBExamples.map((entry) {
        String boldText = entry["bold"] ?? "";
        String lightText = entry["light"] ?? "";
        return RichText(
          textAlign: TextAlign.start,
          text: TextSpan(
            style: GoogleFonts.poppins(
              fontSize: 15,
              letterSpacing: 0,
              color: contentTextColor.withAlpha(220),
              height: 1.5,
            ),
            children: [
              TextSpan(
                text: boldText,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  letterSpacing: 0,
                  color: contentTextColor.withAlpha(220),
                  height: 1.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const WidgetSpan(child: SizedBox(width: 8)),
              TextSpan(
                text: lightText,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  letterSpacing: 0,
                  color: contentTextColor.withAlpha(220),
                  height: 1.5,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
