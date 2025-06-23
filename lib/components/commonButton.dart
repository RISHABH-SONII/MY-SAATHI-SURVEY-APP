import 'package:flutter/material.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/appTheme/appTextTheme.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/utils/appextensions.dart';

class CommonButton extends StatelessWidget {
  final String btnText;
  final VoidCallback? onTap; // Make this `final`
  final bool isIcon; // Make this `final`
  final IconData? iconName;
  final EdgeInsets? padding;
  final bool isLoading;
  final Color? backgroundColor;
  final double? fontSize;

  const CommonButton({
    super.key,
    required this.btnText,
    this.onTap,
    this.isIcon = false,
    this.iconName,
    this.padding,
    this.isLoading = false,
    this.backgroundColor,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    return isIcon
        ? GestureDetector(
            onTap: onTap,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: scaffoldColor,
                          strokeWidth: 2.5,
                        ),
                      )
                    : ContentProvider(
                        content: btnText,
                  color: scaffoldColor,
                  fontWeight: FontWeight.w700,
                      ),
                5.kw,
                Icon(
                  iconName,
                  color: scaffoldColor,
                  size: MediaQuery.of(context).size.height / 40,
                )
              ],
            ),
          )
        : SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: padding ?? const EdgeInsets.symmetric(vertical: 5),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
                backgroundColor: backgroundColor ?? mainButtonColor,
              ),
              onPressed: onTap,
              child: isLoading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        color: scaffoldColor,
                        strokeWidth: 2.5,
                      ),
                    )
                  : ContentProvider(
                fontSize: fontSize,
                align: TextAlign.center,
                      content: btnText,
                color: scaffoldColor,
                    ),

              // Text(
              //         textAlign: TextAlign.center,
              //         btnText,
              //         style: TextStyle(
              //             color: mainButtonTextColor, fontSize: fontSize ?? 15),
              //       ),
            ),
          );
  }
}
