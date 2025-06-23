import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/customDivider.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class FaqQuestions extends StatelessWidget {
  final List<String> questions;
  final String? header;

  const FaqQuestions({super.key, required this.questions, this.header});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: questions.asMap().entries.map((entry) {
        int index = entry.key + 1;
        String question = entry.value;

        return Column(
          children: [
            InkWell(
              onTap: () {
                Get.toNamed(
                  Routes.faqPage,
                  arguments: {
                    "header": header ?? "",
                    "question": question,
                  },
                );
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5.0),
                // Add spacing
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ContentProvider(
                      content: "$index.",
                    ),
                    7.kw,
                    Expanded(
                      child: ContentProvider(
                        letterSpacing: 0,
                        content: question,
                        align: TextAlign.start,
                      ),
                    ),
                    20.kw,
                    const Icon(
                      Icons.keyboard_arrow_down,
                      color: contentTextColor,
                      size: 18, // Adjust size for better alignment
                    ),
                  ],
                ),
              ),
            ),
            20.kh,
            const CustomDivider(),
            10.kh,
          ],
        );
      }).toList(),
    );
  }
}
