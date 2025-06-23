import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/commonButton.dart';
import 'package:research_app/components/common_textfield.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/worksheets/building_social_support/buildingSocialSupport_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class BuildingSocialSupport extends StatelessWidget {
  BuildingSocialSupport({super.key});

  final BuildingSocialSupportController controller =
  Get.put(BuildingSocialSupportController());

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Building a Strong Social Support Network",
          isArrowBack: true,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ListView(
            children: [
              const ContentProvider(
                content: "Building a Strong Social Support Network",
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
                "Supportive relationships can provide emotional help, motivation, and practical assistance.",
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
          content: "A) Reflect on Existing Relationships",
        ),
        5.kh,
        const ContentProvider(
          content: "List people or groups that currently support you (friends, family, clubs, mentors).",
        ),
        5.kh,
        CommonTextField(
          controller: controller.existingRelationshipsController,
          onChanged: (value) => controller.existingRelationshipsController.text = value,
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
          content: "B) Identify Gaps or Needs",
        ),
        5.kh,
        const ContentProvider(
          content: "What kinds of support are missing? (e.g., academic help, emotional support, career advice)",
        ),
        5.kh,
        _bulletPointMaker("",
            "My unmet needs:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.unmetNeedsController,
          onChanged: (value) => controller.unmetNeedsController.text = value,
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
          content: "C) Reach Out and Engage",
        ),
        5.kh,
        const ContentProvider(
          content: "Ways to meet new people or strengthen existing connections (e.g., joining a study group, calling a mentor).",
        ),
        10.kh,
        CommonTextField(
          controller: controller.reachOutController,
          onChanged: (value) => controller.reachOutController.text = value,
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
          content: "D) Offer Support to Others",
        ),
        5.kh,
        const ContentProvider(
          content:
          "Relationships are two-way streets. How can you be there for others?",
        ),
        5.kh,
        _bulletPointMaker("",
            "Practical or emotional help I can offer:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.offerSupportController,
          onChanged: (value) => controller.offerSupportController.text = value,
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
          content: "E) Maintain and Strengthen Connections",
        ),
        5.kh,
        const ContentProvider(
          content: "Regular check-ins, shared activities, and open communication keep networks strong.",
        ),
        5.kh,
        _bulletPointMaker("",
            "Plan for weekly or monthly check-ins:",
            isDot: true),
        5.kh,
        CommonTextField(
          controller: controller.strengthenConnectionsController,
          onChanged: (value) => controller.strengthenConnectionsController.text = value,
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
