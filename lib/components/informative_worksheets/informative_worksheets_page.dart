import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/informative_worksheets/informative_worksheets_controller.dart';
import 'package:research_app/components/mySnackbar.dart';

class InformativeWorksheets extends StatelessWidget {
  InformativeWorksheets({super.key});
  final InformativeWorksheetsController controller = Get.put(InformativeWorksheetsController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar2(
        titleText: "Informative Worksheets",
        isArrowBack: true,
      ),
      body: Padding(
          padding: const EdgeInsets.only(left: 16.0,top: 16.0,right: 16.0,bottom: 0.0),
          child: ListView.builder(
              itemCount: controller.totalWorksheets.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Card(
                      color: themeColor,
                      child: ListTile(
                        title: ContentProvider(
                          color: scaffoldColor,
                          content: controller.totalWorksheets[index],
                        ),
                        onTap: () {
                          final title = controller.totalWorksheets[index];
                          final route = controller.worksheetRoutes[title];
                          if (route != null) {
                            Get.toNamed(route);
                          } else {
                            showSnackbar("Navigation Error", "No screen mapped for \"$title\"");
                          }
                        },
                      ),
                    ),
                    SizedBox(height: index == controller.totalWorksheets.length ? 0 : 10),
                  ],
                );
              })),
    );
  }
}
