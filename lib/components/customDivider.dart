import 'package:flutter/material.dart';
import 'package:research_app/appTheme/appColors.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Divider(
      color: boxShadowColor,
      height: 0.5,
      thickness: 0.7,

    );
  }
}
