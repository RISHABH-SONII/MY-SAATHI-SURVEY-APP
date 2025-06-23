import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/functions.dart';
import 'package:research_app/components/web_view_module/WebView.dart';
import 'package:research_app/dashboard_module/dashboard_controller.dart';
import 'package:research_app/utils/appextensions.dart';

class DashboardPage extends StatelessWidget {
  DashboardPage({super.key}){
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final arg = Get.arguments;
      if (arg != null && arg is int && arg >= 0 && arg < 4) {
        controller.currentIndex.value = arg;
      }
    });
  }

  final DashboardController controller = Get.put(DashboardController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar2(
        titleText: "MYSaathi",
        isArrowBack: false,
        isMenuIcon: true,
      ),
      drawer: Drawer(
        backgroundColor: Colors.white,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              child: Column(
                children: [
                  DrawerHeader(
                    decoration: const BoxDecoration(color: themeColor),
                    margin: EdgeInsets.zero,
                    padding: EdgeInsets.zero,
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.35,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: themeColor,
                      ),
                      child: Image.asset(
                        "assets/images/sideBarAppIcon.png",
                        width: MediaQuery.of(context).size.width * 1.5, // 80% of screen width
                        height: MediaQuery.of(context).size.height * 0.35,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  20.kh,
                  ListTile(
                    onTap: () {
                      Get.to(() => WebViewScreen(
                            url:
                                "https://sites.google.com/view/privacy-policy-mhsaathi/home",
                        titleName: "Privacy-policy",
                          ));
                    },
                    leading: const Icon(Icons.home,color: themeColor,),
                    title: const ContentProvider(
                      content: "Privacy policy",
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      Get.to(() => WebViewScreen(
                            url:
                                "https://sites.google.com/view/terms-conditions-mhsaathi/home",
                        titleName: "Terms & conditions",
                          ));
                    },
                    leading: const Icon(Icons.settings,color: themeColor,),
                    title: const ContentProvider(
                      content: "Terms & conditions",
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      MyFunctions.openWhatsApp(
                        phoneNumber: "919674308981", // Use country code + number (no '+' sign)
                        message: "Hi, I'm facing an issue with the app. Could you please help me resolve it?",
                      );
                    },
                    leading: const Icon(Icons.help, color: themeColor),
                    title: const ContentProvider(
                      content: "Help",
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      showDialogue(context, "deleteAccount");
                    },
                    leading: const Icon(Icons.delete,color: themeColor,),
                    title: const ContentProvider(
                      content: "Delete Account",
                    ),
                  ),
                  ListTile(
                    onTap: () {
                      showDialogue(context, "logout");
                    },
                    leading: const Icon(Icons.logout_outlined,color: themeColor,),
                    title: const ContentProvider(
                      content: "Logout",
                    ),
                  ),
                  ListTile(
                    leading: const Icon(Icons.info,color: themeColor,),
                    title: Obx(
                      ()=> ContentProvider(
                            content: "App Version: ${controller.appVersion.value}",
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      body: Obx(
        () {
          return IndexedStack(
            index: controller.currentIndex.value,
            children: controller.screens,
          );
        },
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.white60,
          backgroundColor: bottomNavigationBarColor,
          currentIndex: controller.currentIndex.value,
          onTap: (index) {
            controller.currentIndex.value = index;
          },
          items: const [
            BottomNavigationBarItem(label: "Home", icon: Icon(Icons.home)),
            BottomNavigationBarItem(
                label: "Mood", icon: Icon(Icons.emoji_emotions)),
            BottomNavigationBarItem(label: "Reminder", icon: Icon(Icons.notifications)),
            BottomNavigationBarItem(
                label: "Goals", icon: Icon(Icons.golf_course)),
            BottomNavigationBarItem(
                label: "Journaling", icon: Icon(Icons.textsms_rounded)),
          ],
        ),
      ),
    );
  }

  Future<void> showDialogue(BuildContext context,String methodName) {
    return AwesomeDialog(
      btnCancelColor: themeColor,
      btnOkColor: CupertinoColors.destructiveRed,
      context: context,
      dialogType: DialogType.noHeader,
      width: 320,
      buttonsBorderRadius: const BorderRadius.all(
        Radius.circular(10),
      ),
      dismissOnTouchOutside: false,
      dismissOnBackKeyPress: false,
      headerAnimationLoop: true,
      animType: AnimType.topSlide,
      title: methodName == "logout" ? 'Logout Confirmation' : "Delete Confirmation",
      desc: methodName == "logout" ? 'Are you sure you want to logout?' : "Are you sure you want to delete your account ?",
      showCloseIcon: false,
      btnCancelText: "Cancel",
      btnCancelOnPress: () {
        Get.back();
      },
      btnOkText: methodName == "logout" ? "Logout" : "Delete",
      btnOkOnPress: () async {
        Get.back();
        if(methodName == "logout"){
          await controller.logoutUser();
        }else{
          await controller.deleteUser();
        }
      },
    ).show(); // returns Future<void>
  }
}
