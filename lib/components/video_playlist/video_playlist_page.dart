import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/custom_appBar2.dart';
import 'package:research_app/components/video_playlist/video_playlist_controller.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class VideoPlaylistPage extends StatelessWidget {
  VideoPlaylistPage({super.key});

  VideoPlaylistController controller = Get.put(VideoPlaylistController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar2(
        titleText: controller.playListName,
        isArrowBack: true,
        onTap: () {
          Get.back();
        },
      ),
      body: Padding(
        padding: const EdgeInsets.only(
            left: 16.0, top: 16.0, right: 16.0, bottom: 0.0),
        child: Column(
          children: [
            const ContentProvider(
              content:
                  "Easy ways to help you relax and feel calmer. Little things that help you slow down and feel better.",
              isBold: true,
              fontWeight: FontWeight.w500,
              align: TextAlign.justify,
            ),
            10.kh,
            Expanded(
              child: Obx(
                () {
                  if (controller.videoDetails.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  return ListView.builder(
                      itemCount: controller.videoDetails.length,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            Card(
                              margin: const EdgeInsets.symmetric(horizontal: 0,vertical: 5),
                              color: themeColor,
                              child: ListTile(
                                title: ContentProvider(
                                  color: scaffoldColor,
                                  content: controller.videoDetails[index]
                                      ['title'],
                                ),
                                onTap: () {
                                  final title = controller.videoDetails[index]['title'];
                                  final videoId = controller.videoDetails[index]['id'];
                                  Get.toNamed(Routes.videoPlayer,arguments: {"title":"$title","id":"$videoId","playListName":controller.playListName});
                                },
                              ),
                            ),
                          ],
                        );
                      });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}