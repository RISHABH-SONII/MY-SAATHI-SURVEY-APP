import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';

class CustomAppBar2 extends StatelessWidget implements PreferredSizeWidget {
  final bool isArrowBack;
  final String titleText;
  final IconData? iconName;
  final IconData? actionIconName;
  final IconData? actionIconName2;
  final VoidCallback? actionOnTap;
  final VoidCallback? actionOnTap2;
  final VoidCallback? onTap;
  final bool isMenuIcon;
  const CustomAppBar2({
    super.key,
    this.isArrowBack = false, // Default value
    this.isMenuIcon = false, // Default value
    required this.titleText,
    this.iconName,
    this.actionIconName,
    this.actionIconName2,
    this.actionOnTap,
    this.actionOnTap2,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: appBarColor,
      centerTitle: true,
      title: ContentProvider(content: titleText,color: appBarTitleTextColor,fontWeight: FontWeight.w700, fontSize: 18),
      // Text(titleText,
      //     style: mediumTextBold.copyWith(color: appBarTitleTextColor)),
      automaticallyImplyLeading: false,
      leading: isArrowBack
          ? IconButton(
              icon: Icon(iconName ?? Icons.arrow_back, color: scaffoldColor),
              onPressed: onTap ?? () => Get.back(),
            )
          : isMenuIcon
              ? IconButton(
                  icon: const Icon(Icons.menu, color: scaffoldColor),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                )
              : null,
      actions: [
        actionIconName2 != null
            ? InkWell(
            onTap: actionOnTap2,
            child: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Icon(
                actionIconName2,
                color: scaffoldColor,
              ),
            ))
            : const SizedBox(),
        actionIconName != null
            ? InkWell(
                onTap: actionOnTap,
                child: Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Icon(
                    actionIconName,
                    color: scaffoldColor,
                  ),
                ))
            : const SizedBox(),
      ], // No leading icon if false
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}