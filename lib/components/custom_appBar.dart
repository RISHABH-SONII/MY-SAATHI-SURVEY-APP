import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/appTheme/appTextTheme.dart';
import 'package:research_app/components/contentProvider.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool isArrowBack;
  final String titleText;
  final IconData? iconName;
  final VoidCallback? onTap;
  final bool isMenuIcon;

  const CustomAppBar({
    super.key,
    this.isArrowBack = false, // Default value
    this.isMenuIcon = false, // Default value
    required this.titleText,
    this.iconName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: Colors.transparent,
      shadowColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      centerTitle: true,
      title: ContentProvider(content: titleText,color: appBarTitleTextColor),
      // Text(
      //   titleText,
      //   style: mediumTextBold.copyWith(color: appBarTitleTextColor)
      // ),
      automaticallyImplyLeading: false,
      leading: isArrowBack
          ? IconButton(
        icon: Icon(iconName ?? Icons.arrow_back, color: contentTextColor),
        onPressed: onTap ?? () => Get.back(),
      )
          : isMenuIcon
          ? IconButton(
        icon: const Icon(Icons.menu, color: contentTextColor),
        onPressed: () => Scaffold.of(context).openDrawer(),
      )
          : null,
      // leading: isArrowBack
      //     ? IconButton(
      //   icon: Icon(iconName ?? Icons.arrow_back,color: scaffoldColor,),
      //   onPressed: () {
      //     if(onTap != null){
      //       onTap!();
      //     }
      //     else{
      //       Get.back();
      //     }
      //   },
      // )
      //     : null,
      // actions: isMenuIcon
      //     ? [
      //   InkWell(
      //     onTap: () => Scaffold.of(context).openDrawer(),
      //     child: const Padding(
      //       padding: EdgeInsets.symmetric(horizontal: 16.0),
      //       child: Icon(Icons.menu),
      //     ),
      //   ),
      // ]
      //     : null,

      // actions: [
      //   InkWell(
      //     onTap: ()async {
      //       await UserPref().deleteUserDetails();
      //       String? userEmail = await UserPref().getUserEmail();
      //       if(userEmail == null){
      //         Get.offAllNamed(Routes.login,arguments: "");
      //       }
      //     },
      //       child: const Icon(Icons.logout)),
      // ],// No leading icon if false
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
