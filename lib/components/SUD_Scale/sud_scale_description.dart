import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/SUD_Scale/sudScale_service.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/utils/appextensions.dart';

class SudScaleDescription extends StatelessWidget {
  SudScaleDescription({super.key});

  final SudScaleService service = Get.find<SudScaleService>();

  // final SudScaleController controller = Get.put(SudScaleController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: const CustomAppBar2(
          titleText: "Learn more about SUD Scale",
          isArrowBack: true,
          iconName: Icons.cancel_outlined,
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: _questionAnswer(),
          ),
        ),
      ),
    );
  }

  Widget _questionAnswer() {
    return Column(
      children: service.questionsAnswers.entries.map((entry) {
        String question = entry.key;
        String answer = entry.value;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ContentProvider(
              content: question,
              isBold: true,
              fontSize: 15,
            ),
            10.kh,
            _formattedAnswer(answer),
            15.kh,
          ],
        );
      }).toList(),
    );
  }

  Widget _formattedAnswer(String text) {
    return RichText(
      text: TextSpan(
        children: _parseText(text),
        style: GoogleFonts.poppins(
          fontSize: 15,
          letterSpacing: 0,
          color: contentTextColor,
          height: 1.5,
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
                color: contentTextColor,
                height: 1.5,
                fontWeight: FontWeight.bold),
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
            color: contentTextColor,
            height: 1.5,
            fontWeight: FontWeight.normal,
          ),
        ));
        return "";
      },
    );
    return spans;
  }
}
