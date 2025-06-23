import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/listPointFormatter.dart';
import 'package:research_app/components/worksheets/reducing_critical_shame_and_guilt/reducingCriticalShameAndGuilt_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class ReducingCriticalShameAndGuilt extends StatelessWidget {
  ReducingCriticalShameAndGuilt({super.key});

  final ReducingCriticalShameAndGuiltController controller =
      Get.put(ReducingCriticalShameAndGuiltController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Reducing Critical Shame and Guilt",
          isArrowBack: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content: "Reducing Critical Shame and Guilt",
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
                    "Excessive shame or guilt can halt personal growth. Healthy self-compassion leads to better emotional well-being and motivation.",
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
                        padding: const EdgeInsets.only(top: 1.0),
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
              // _eSection(),
              // 20.kh,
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

  Widget _aSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "A) Differentiate Guilt and Shame",
        ),
        5.kh,
        _bulletPointMaker("", "Guilt:", isDot: true, isGuiltShame: false),
        const Padding(
          padding: EdgeInsets.only(left: 17.0),
          child: ContentProvider(
            content:
                "Feeling bad about something you did (“I made a mistake”).",
          ),
        ),
        5.kh,
        _bulletPointMaker("", "Shame:", isDot: true, isGuiltShame: false),
        const Padding(
          padding: EdgeInsets.only(left: 17.0),
          child: ContentProvider(
            content:
                "Feeling bad about who you are (“I am the mistake”). Write one example of each in your own words:",
          ),
        ),
        5.kh,
        _bulletPointMaker("", "Guilt Example:", isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.guiltExampleController,
          onChanged: (value) => controller.guiltExampleController.text = value,
        ),
        5.kh,
        _bulletPointMaker("", "Shame Example:", isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.shameExampleController,
          onChanged: (value) => controller.shameExampleController.text = value,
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
          content: "B) Identify Triggers & Thoughts:",
        ),
        5.kh,
        const ContentProvider(
          content: "When do you feel shame or guilt most strongly?",
        ),
        5.kh,
        _bulletPointMaker("", "Guilt Triggers", isDot: true),
        5.kh,
        CommonTextField(
          hintText: "Situations that spark guilt: ",
          controller: controller.triggersController1,
          onChanged: (value) => controller.triggersController1.text = value,
        ),
        10.kh,
        CommonTextField(
          hintText: "Typical self‑talk: ",
          controller: controller.triggersController2,
          onChanged: (value) => controller.triggersController2.text = value,
        ),
        5.kh,
        _bulletPointMaker("", "Shame Triggers", isDot: true),
        5.kh,
        CommonTextField(
          hintText: "Situations that spark guilt:",
          controller: controller.thoughtsController1,
          onChanged: (value) => controller.thoughtsController1.text = value,
        ),
        10.kh,
        CommonTextField(
          hintText: "Typical self‑talk:",
          controller: controller.thoughtsController2,
          onChanged: (value) => controller.thoughtsController2.text = value,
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
          content: "C) Self‑Compassion & Cognitive Check",
        ),
        5.kh,
        _bulletPointMaker("", "For Guilt (Healthy Responsibility)",
            isDot: true),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              ListPointFormatter(
                index: 1,
                text: "Reality check: Was a value or rule truly broken?",
                pointNoFontSize: 13,
                pointTopPadding: 2,
              ),
            ],
          ),
        ),
        10.kh,
        Padding(
          padding: const EdgeInsets.only(left: 25.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: 8.0,
                runSpacing: -8.0,
                children: [
                  _buildRadio("Yes"),
                  _buildRadio("No"),
                ],
              ),
            ],
          ),
        ),
        10.kh,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              ListPointFormatter(
                index: 2,
                text:
                    "Balanced statement: Something like- “I regret something I did, and I can repair it by doing XYZ.”",
                pointNoFontSize: 13,
                pointTopPadding: 2,
              ),
            ],
          ),
        ),
        10.kh,
        Padding(
          padding: const EdgeInsets.only(left: 25.0, right: 16.0),
          child: CommonTextField(
            controller: controller.selfCompassionController1,
            onChanged: (value) =>
            controller.selfCompassionController1.text = value,
          ),
        ),
        _bulletPointMaker("", "For Shame (Self‑Acceptance)", isDot: true),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              ListPointFormatter(
                index: 1,
                text:
                    "Reframe the “I am…” label into a behaviour or state: Instead of “I am worthless/ashamed/broken” etc.,  say - “I experienced _____, that is making me feel ashamed”",
                pointNoFontSize: 13,
                pointTopPadding: 2,
              ),
            ],
          ),
        ),
        10.kh,
        Padding(
          padding: const EdgeInsets.only(left: 25.0, right: 16.0),
          child: CommonTextField(
            controller: controller.selfCompassionController2,
            onChanged: (value) =>
            controller.selfCompassionController2.text = value,
          ),
        ),
        10.kh,
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            children: [
              ListPointFormatter(
                index: 2,
                text:
                "Kind phrase to self (talk as you would to a friend):",
                pointNoFontSize: 13,
                pointTopPadding: 2,
              ),
            ],
          ),
        ),
        10.kh,
        Padding(
          padding: const EdgeInsets.only(left: 25.0, right: 16.0),
          child: CommonTextField(
            controller: controller.selfCompassionController3,
            onChanged: (value) =>
            controller.selfCompassionController3.text = value,
          ),
        ),
      ],
    );
  }

  // Widget _dSection() {
  //   return Column(
  //     crossAxisAlignment: CrossAxisAlignment.start,
  //     children: [
  //       const ContentProvider(
  //         isBold: true,
  //         content: "D) Develop Corrective Actions",
  //       ),
  //       5.kh,
  //       const ContentProvider(
  //         content:
  //             "If guilt is valid, what actions can you take to make amends or improve?",
  //       ),
  //       5.kh,
  //       _bulletPointMaker("", "Action Plan:", isDot: true),
  //       5.kh,
  //       CommonTextField(
  //         controller: controller.actionPlanController,
  //         onChanged: (value) => controller.actionPlanController.text = value,
  //       ),
  //     ],
  //   );
  // }

  Widget _dSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "D) Monitor and Reflect",
        ),
        5.kh,
        _bulletPointMaker("", "How does practicing self-compassion feel?",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.selfCompassionFeelingsController,
          onChanged: (value) =>
              controller.selfCompassionFeelingsController.text = value,
        ),
        5.kh,
        _bulletPointMaker("", "Changes in shame/guilt levels:", isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.changeInGuiltShameController,
          onChanged: (value) =>
              controller.changeInGuiltShameController.text = value,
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
      {bool isLabelBold = false, bool isDot = true, isGuiltShame = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
            flex: isGuiltShame ? 0 : 0,
            child: _bullet(label, isDot: isDot, isLabelBold: isLabelBold)),
        isGuiltShame ? 5.kw : 0.kw,
        Flexible(
          child: Padding(
            padding: EdgeInsets.only(top: 8.0, left: isGuiltShame ? 0.0 : 0.0),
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
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Radio<String>(
              value: label,
              activeColor: themeColor,
              groupValue: controller.cStepYesNo.value,
              onChanged: (value) => controller.cStepYesNo.value = value!,
              visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            ContentProvider(
              content: label,
              isBold: true,
              fontSize: 13,
            ),
          ],
        ));
  }
}
