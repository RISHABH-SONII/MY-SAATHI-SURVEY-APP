import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:research_app/appTheme/appColors.dart';

class HeadingProvider extends StatelessWidget {
  final String content;
  final Color? color;
  final double? fontSize;
  const HeadingProvider({super.key,required this.content,this.color,this.fontSize});

  @override
  Widget build(BuildContext context) {
    return Text(content,textAlign: TextAlign.justify,style: GoogleFonts.poppins(
      fontSize: fontSize ?? 17,
      letterSpacing: 0,
      color: color ?? contentTextColor,
        fontWeight: FontWeight.w800,
    ),);
  }
}