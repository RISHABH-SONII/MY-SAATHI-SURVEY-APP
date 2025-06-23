import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/addressing_avoidance/addressingAvoidance_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class AddressingAvoidance extends StatelessWidget {
  AddressingAvoidance({super.key});

  final AddressingAvoidanceController controller =
  Get.put(AddressingAvoidanceController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText:
          "Addressing Avoidance",
          isArrowBack: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content:
                "Addressing Avoidance",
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
                "Avoidance can stem from fear, uncertainty, or a desire to escape discomfort. Confronting it helps build resilience and self-confidence.",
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

  Widget _aSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ContentProvider(
          isBold: true,
          content: "A) Recognize Avoidance Patterns",
        ),
        5.kh,
        const ContentProvider(
          content: "Think about a recent situation (school assignment, social event, personal project) that you avoided.",
        ),
        5.kh,
        _bulletPointMaker("", "Situation I avoided:", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.avoidedSituationController,
          onChanged: (value) => controller.avoidedSituationController.text = value,
        ),
        5.kh,
        _bulletPointMaker("", "What I told myself (excuses or justifications):", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.excusesController,
          onChanged: (value) => controller.excusesController.text = value,
        ),
        5.kh,
        _bulletPointMaker("", "My emotions at the time:", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.emotionsDuringAvoidanceController,
          onChanged: (value) => controller.emotionsDuringAvoidanceController.text = value,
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
          content: "B) Identify Underlying Thoughts/Feelings",
        ),
        5.kh,
        const ContentProvider(
          content:
          "What fears or beliefs kept you from facing the task?",
        ),
        5.kh,
        _bulletPointMaker("", "Key fears or beliefs:", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.fearsOrBeliefsController,
          onChanged: (value) => controller.fearsOrBeliefsController.text = value,
        ),
        5.kh,
        _bulletPointMaker("", "Emotion's involved (anxiety,guilt,frustration,etc.):", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.involvedEmotionsController,
          onChanged: (value) => controller.involvedEmotionsController.text = value,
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
          content: "C) Challenge and Reframe Beliefs",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Write your negative belief in the first box and an alternative, balanced perspective in the second box.",
        ),
        10.kh,
        const ContentProvider(
          content: "Negative Belief",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.negativeBeliefController,
          onChanged: (value) => controller.negativeBeliefController.text = value,
        ),
        10.kh,
        const ContentProvider(
          content: "Reframed Belief",
          isBold: true,
        ),
        5.kh,
        CommonTextField(
          controller: controller.reframedBeliefController,
          onChanged: (value) => controller.reframedBeliefController.text = value,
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
          content: "D) Create an Action Plan",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Break the avoided task into smaller parts. Choose a short-term goal.",
        ),
        5.kh,
        _bulletPointMaker("", "Small steps I can take:", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.smallStepsController,
          onChanged: (value) => controller.smallStepsController.text = value,
        ),
        5.kh,
        _bulletPointMaker("", "Short-term goal (with a deadline):", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.shortTermGoalController,
          onChanged: (value) => controller.shortTermGoalController.text = value,
        ),
        5.kh,
        _bulletPointMaker("", "Reward for completing the first step:", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.rewardController,
          onChanged: (value) => controller.rewardController.text = value,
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
          content: "E) Reflect on the Process",
        ),
        5.kh,
        const ContentProvider(
          content:
          "After completing the entire task:",
        ),
        5.kh,
        _bulletPointMaker("", "What did I learn about myself?", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.selfReflectionController,
          onChanged: (value) => controller.selfReflectionController.text = value,
        ),
        5.kh,
        _bulletPointMaker("", "How did my feelings change?", isDot: true,isLabelBold: false),
        5.kh,
        CommonTextField(
          controller: controller.feelingChangesController,
          onChanged: (value) => controller.feelingChangesController.text = value,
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
