import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/worry_time/worryTime_controller.dart';
import 'package:research_app/components/worksheets/worry_time/worryTable/worryTable.dart';
import 'package:research_app/utils/appextensions.dart';

class WorryTime extends StatelessWidget {
  WorryTime({super.key});

  final WorryTimeController controller = Get.put(WorryTimeController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Anxiety-Reducing Technique: Worry Time Worksheet",
          isArrowBack: true,
         
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content: "Anxiety-Reducing Technique: Worry Time Worksheet",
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
                    "Worry Time is a structured approach to managing anxious thoughts. Instead of letting worries take over your day, you set a designated time to process them, helping you regain control and reduce anxiety.",
              ),
              20.kh,
              _step1(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _step2(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _step3(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _step4(),
              20.kh,
              const CustomDivider(),
              20.kh,
              _step5(),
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

  Widget _step1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          content: "Step 1: Set a Specific Worry Slot",
          isBold: true,
        ),
        5.kh,
        const ContentProvider(
          content:
              "Choose a consistent time and place for your daily worry session.",
        ),
        5.kh,
        const ContentProvider(
          content: "My chosen worry time:",
        ),
        2.kh,
        CommonTextField(
          controller: controller.worryTimeController,
          onChanged: (value) => controller.worryTimeController.text = value,
        ),
        5.kh,
        const ContentProvider(
          content: "My designated worry place:",
        ),
        2.kh,
        CommonTextField(
          controller: controller.worryPlaceController,
          onChanged: (value) => controller.worryPlaceController.text = value,
        ),
        10.kh,
        const ContentProvider(
          content:
              "Tip: Pick a location you don't typically use, like a specific chair. Avoid places you associate with relaxation, such as your bed.",
        )
      ],
    );
  }

  Widget _step2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "Step 2: Note Worries as They Arise",
        ),
        5.kh,
        const ContentProvider(
          content:
              "When you have an anxious thought outside your worry time, write it down and gently remind yourself: 'I'll deal with this later.'",
        ),
        2.kh,
        CommonTextField(
          controller: controller.noteWorriesController,
          onChanged: (value) => controller.noteWorriesController.text = value,
        ),
      ],
    );
  }

  Widget _step3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "Step 3: Delay the Worry",
        ),
        5.kh,
        const ContentProvider(
          content:
              "After noting your worries, return to your current activity. Remember, you're not ignoring them-you're postponing them to a structured time.",
        ),
        5.kh,
        const ContentProvider(
          content: "How did it feel to delay your worries?",
        ),
        5.kh,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              spacing: 8.0,
              runSpacing: -8.0,
              children: [
                _buildRadio("Easy"),
                _buildRadio("Neutral"),
                _buildRadio("Difficult"),
              ],
            ),
          ],
        ),
      ],
    );
  }

  Widget _step4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "Step 4: Use the Worry Window",
        ),
        5.kh,
        const ContentProvider(
          content:
              "During your designated worry time, review each worry and ask yourself:",
        ),
        5.kh,
        _bulletPointMaker("",
            "Is this something I can take action on? If yes, brainstorm a small step.",
            isDot: false),
        10.kh,
        _bulletPointMaker("",
            "Is this outside my control? If yes, acknowledge it and focus on acceptance.",
            isDot: false),
        10.kh,
        WorryTable(
          controller: controller,
        ),
      ],
    );
  }

  Widget _step5() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "Step 5: Stop After the Slot",
        ),
        5.kh,
        const ContentProvider(
          content: "Once your worry session ends:",
        ),
        5.kh,
        _bulletPointMaker("", "Cross off worries that no longer feel relevant.",
            isDot: false),
        5.kh,
        _bulletPointMaker("",
            "Remind yourself that new worries will wait for the next session.",
            isDot: false),
        5.kh,
        _bulletPointMaker("",
            "If feeling residual anxiety, practice a short calming exercise (e.g., deep breathing).",
            isDot: false),
        10.kh,
        const ContentProvider(
          content:
              "Reflection: What did you notice about your worries after the session?",
        ),
        5.kh,
        CommonTextField(
          controller: controller.reflectionController,
          onChanged: (value) => controller.reflectionController.text = value,
        )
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

  Widget _bulletPointMaker(
    String label,
    String content, {
    bool isLabelBold = false,
    bool isDot = true,
    isSpace = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold)),
        Expanded(
          flex: 15,
          child: Padding(
            padding: EdgeInsets.only(top: 8.0, left: isSpace ? 2.0 : 0.0),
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

  Widget _buildRadio(String label) {
    return Obx(() => Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: label,
          activeColor: themeColor,
          groupValue: controller.worryDifficulty.value,
          onChanged: (value) => controller.worryDifficulty.value = value!,
          visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        ContentProvider(content: label,isBold: true,fontSize: 13,),
      ],
    ));
  }

}
