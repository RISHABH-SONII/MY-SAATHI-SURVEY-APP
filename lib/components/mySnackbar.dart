import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/appTheme/appTextTheme.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/utils/appextensions.dart';

void showSnackbar(String title, String message) {
  final context = Get.context;
  if (context == null) return;

  final snackBar = SnackBar(
    content: TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 500),
      // Animation duration
      curve: Curves.easeOutBack,
      // Smooth entrance curve
      tween: Tween<double>(begin: 0.0, end: 1.0),
      // Scale from 0 to 1
      builder: (context, scale, child) {
        return Transform.scale(
          scale: scale,
          child: child,
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ContentProvider(
            content: title,
            fontWeight: FontWeight.bold,
            color: scaffoldColor,
          ),
          // Text(
          //   title,
          //   style: mediumTextBold.copyWith(
          //       fontSize: 15,
          //       color: scaffoldColor,
          //       fontWeight: FontWeight.w200),
          // ),
          2.5.kh,
          ContentProvider(
              content: message,
              color: scaffoldColor,
              fontSize: 13,
              fontWeight: FontWeight.w600),
          // Text(
          //   message,
          //   style: smallTextRegular.copyWith(
          //       fontSize: 13,
          //       color: scaffoldColor,
          //       fontWeight: FontWeight.w600),
          // ),
        ],
      ),
    ),
    duration: const Duration(seconds: 2),
    backgroundColor: themeColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(15),
        topLeft: Radius.circular(15),
      ),
    ),
    // margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 0),
    // behavior: SnackBarBehavior.floating, // Similar to Get.snackbar positioning
    dismissDirection: DismissDirection.horizontal,
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
