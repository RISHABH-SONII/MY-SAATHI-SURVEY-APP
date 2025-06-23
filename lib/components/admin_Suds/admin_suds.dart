import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/components/admin_Suds/admin_suds_controller.dart';
import 'package:research_app/components/contentProvider.dart';

class AdminSuds extends StatelessWidget {
  final bool? isLower;
  final bool? isSame;
  final bool? isHigher;

  AdminSuds({super.key, this.isLower = false, this.isSame = false, this.isHigher = false});

  final AdminSudsController controller = Get.put(AdminSudsController());

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      ContentProvider(
        content: isHigher ?? false
            ? controller.contents[0]
            : (isSame ?? false ? controller.contents[1] : controller.contents[2]),
      ),
    ]);
  }
}