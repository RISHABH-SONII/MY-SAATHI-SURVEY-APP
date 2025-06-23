// import 'package:flutter/material.dart';
// import 'package:research_app/appTheme/appColors.dart';
// import 'package:research_app/appTheme/appTextTheme.dart';
// import 'package:research_app/utils/appextensions.dart';
//
// class ContentProvider extends StatelessWidget {
//   final String? content;
//   final bool? isBold;
//   final double? fontSize;
//   final bool isReachText;
//   final String? prevText;
//   final String? boldText;
//   final String? afterText;
//   final String? boldText2;
//   final String? afterText2;
//   final Color? color;
//
//   const ContentProvider(
//       {super.key, this.content, this.isBold,this.fontSize,this.isReachText = false,this.prevText,this.boldText,this.afterText,this.color,this.boldText2,this.afterText2});
//
//   @override
//   Widget build(BuildContext context) {
//     return isReachText?
//     RichText(
//       textAlign: TextAlign.justify,
//       text: TextSpan(
//         style: smallTextRegular.copyWith(fontSize: fontSize ?? 15, color: color ?? Colors.black,height:1.5),
//         children: [
//           TextSpan(text: "${prevText ?? ""} "),
//           TextSpan(
//             text: "${boldText ?? ""} ",
//             style: const TextStyle(fontWeight: FontWeight.bold),
//           ),
//           TextSpan(text: afterText),
//           TextSpan(
//             text: "${boldText2 ?? ""} ",
//             style: const TextStyle(fontWeight: FontWeight.bold),
//           ),
//           TextSpan(text: afterText2),
//         ],
//       ),
//     ):
//       Text(
//       content ?? "",
//       textAlign: TextAlign.justify,
//       style: (isBold ?? false)
//           ? mediumTextBold.copyWith(fontSize: fontSize, color: color ?? contentTextColor.withAlpha(220),fontWeight: FontWeight.w100)
//           : smallTextRegular.copyWith(fontSize: fontSize ?? 15, color: color ?? contentTextColor),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/appTheme/appTextTheme.dart';

class ContentProvider extends StatelessWidget {
  final String? content;
  final bool? isBold;
  final double? fontSize;
  final FontWeight? fontWeight;
  final bool isRichText;
  final List<Map<String, bool>>?
      richTextSegments; // List of text segments with bold flag
  final Color? color;
  final TextAlign align;
  final double? lineHeight;
  final double? letterSpacing;

  const ContentProvider({
    super.key,
    this.content,
    this.isBold,
    this.fontSize,
    this.fontWeight,
    this.isRichText = false,
    this.richTextSegments, // Dynamic multiple text sections
    this.color,
    this.align = TextAlign.justify,
    this.lineHeight,
    this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return isRichText && richTextSegments != null
        ? RichText(
            textAlign: align,
            text: TextSpan(
              style: GoogleFonts.poppins(
                fontSize: fontSize ?? 15,
                color: color ?? Colors.black,
                height: 1.5,
                letterSpacing: 0.5,
              ),
              children: richTextSegments!.map((segment) {
                return TextSpan(
                  text: segment.keys.first, // Text content
                  style: GoogleFonts.poppins(
                    fontSize: fontSize ?? 15,
                    color: color ?? Colors.black,
                    height: 1.5,
                    letterSpacing: 0.5,
                    fontWeight: segment.values.first
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                );
              }).toList(),
            ),
          )
        : Text(
      content ?? "",
      textAlign: align,
      style: GoogleFonts.poppins(
        fontSize: fontSize ?? 15,
        letterSpacing: letterSpacing ?? 0,
        color: color ?? contentTextColor.withAlpha(220),
        fontWeight: (isBold ?? false)
            ? (fontWeight ?? FontWeight.bold)
            : (fontWeight ?? FontWeight.normal),
        height: lineHeight,
      ),
    );
  }
}
