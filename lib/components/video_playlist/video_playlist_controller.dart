import 'dart:convert';

import 'package:get/get.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import 'package:http/http.dart' as http;

class VideoPlaylistController extends GetxController{
  String playListName = "";
  final RxList<Map<String, String>> videoDetails = <Map<String, String>>[].obs;

  final String apiKey = "AIzaSyCVu5gnsDbhhmPVmmUguYTF6w__T7_vKvI"; // <--- Replace with your key
  List<String> toolUnwindPlaylist = [
    "30VMIEmA114",
    "tEmt1Znux58",
    "02bN4JFx10Y",
    "7Ep5mKuRmAA",
    "0bBOgmc45Cs",
  ];
  List<String> mindfullNessPlaylist = [
    "enJyOTvEn4M",
    "jttcWa7tS38",
    "ElHCp33OIOo",
    "m7gOGd3Yr8w",
    "hL6hEC4w6Ng",
  ];
  @override
  void onInit() {
    super.onInit();
    playListName = Get.arguments["playListName"];
    fetchAllVideoTitles();
  }


  Future<void> fetchAllVideoTitles() async {
    List<String> playlist = playListName == "Mindfulness Practices"
        ? mindfullNessPlaylist
        : toolUnwindPlaylist;

    for (String videoId in playlist) {
      String title = await fetchVideoTitle(videoId);
      print("video title : ${title}");
      videoDetails.add({
        "id": videoId,
        "title": title,
      });
    }

    // if (playlist.isNotEmpty) {
    //   youtubeController.load(playlist.first);
    // }
  }
  Future<String> fetchVideoTitle(String videoId) async {
    final url = Uri.parse(
        "https://www.googleapis.com/youtube/v3/videos?part=snippet&id=$videoId&key=$apiKey");

    final response = await http.get(url);
    print("response Status : ${response.statusCode}");
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      print("response data : ${data}");
      return data['items'][0]['snippet']['title'];
    } else {
      return "Unknown Title";
    }
  }
  @override
  void dispose() {
    super.dispose();
  }
}