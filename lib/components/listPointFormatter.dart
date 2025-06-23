import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';

class ListPointFormatter extends StatelessWidget {
  final int index;
  final String text;
  final bool isbold;
  final double? pointNoFontSize;
  final double? pointTopPadding;

  const ListPointFormatter({
    super.key,
    required this.index,
    required this.text,
    this.isbold = false,
    this.pointNoFontSize = 15,
    this.pointTopPadding = 0.5
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: pointTopPadding!.toDouble()),
          child: ContentProvider(fontSize: pointNoFontSize, fontWeight: FontWeight.w500,
          content: "$index.",
          ),
        ),
        const SizedBox(width: 4),
        Expanded(
          child: RichText(
            textAlign: TextAlign.justify,
            text: TextSpan(
              children: _parseText(text),
              style: GoogleFonts.poppins(
                fontSize: 15,
                letterSpacing: 0,
                color: contentTextColor,
                fontWeight: isbold ? FontWeight.bold : FontWeight.normal,
              ),
              // TextStyle(
              //   fontSize: 15,
              //   color: Colors.black,
              //   letterSpacing: 0,
              //   height: 1.5,
              //   fontWeight: isbold ? FontWeight.bold : FontWeight.normal,
              // ),
            ),
          ),
        ),
      ],
    );
  }

  List<TextSpan> _parseText(String text) {
    List<TextSpan> spans = [];
    RegExp boldPattern = RegExp(r'\*\*(.*?)\*\*'); // Matches **bold text**

    text.splitMapJoin(
      boldPattern,
      onMatch: (match) {
        spans.add(
          TextSpan(
            text: match.group(1),
            style: GoogleFonts.poppins(
              fontSize: 15,
              letterSpacing: 0,
              color: contentTextColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
        return '';
      },
      onNonMatch: (nonBoldText) {
        spans.add(TextSpan(text: nonBoldText,style: GoogleFonts.poppins(
          fontSize: 15,
          letterSpacing: 0,
          color: contentTextColor,
          fontWeight: FontWeight.normal,
        ),));
        return '';
      },
    );

    return spans;
  }
}
