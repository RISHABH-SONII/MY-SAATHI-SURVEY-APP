import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/FAQS/faq_controller.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/utils/appextensions.dart';

class FaqPage extends StatelessWidget {
  FaqPage({super.key});

  final FaqController controller = Get.put(FaqController());
  // controller.header != null ? controller.header.toString() : "",
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar2(
        titleText: "FAQ",
        isArrowBack: true,
        iconName: Icons.cancel_outlined,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ContentProvider(content: controller.question, isBold: true),
              10.kh,
              _formattedAnswer(controller.answer),
            ],
          ),
        ),
      ),
    );
  }

  /// **Helper Function to Format Text (Bold & Normal)**
  Widget _formattedAnswer(String text) {
    return RichText(
      textAlign: TextAlign.justify,
      text: TextSpan(
        children: _parseText(text),
        style: GoogleFonts.poppins(
          fontSize: 15,
          letterSpacing: 0,
          color: contentTextColor.withAlpha(220),
        ),
      ),
    );
  }

  /// **Splits text & applies bold styling where needed**
  List<TextSpan> _parseText(String text) {
    List<TextSpan> spans = [];
    RegExp boldPattern = RegExp(r'\*\*(.*?)\*\*'); // Matches **bold text**

    text.splitMapJoin(
      boldPattern,
      onMatch: (match) {
        spans.add(
          TextSpan(
            text: match.group(1), // Extract bold content
            style: GoogleFonts.poppins(
              fontSize: 15,
              letterSpacing: 0,
              color: contentTextColor.withAlpha(220),
              fontWeight: FontWeight.bold,
            ),
          ),
        );
        return "";
      },
      onNonMatch: (normalText) {
        spans.add(TextSpan(
          text: normalText,
          style: GoogleFonts.poppins(
            fontSize: 15,
            letterSpacing: 0,
            color: contentTextColor.withAlpha(220),
            fontWeight: FontWeight.normal,
          ),
        ));
        return "";
      },
    );

    return spans;
  }
}
