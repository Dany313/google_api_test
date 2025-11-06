import 'package:flutter/material.dart';
import 'package:test_google_api/youtube_video.dart';
import 'package:test_google_api/youtube_video_screen.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class YouTubeVideoListPage extends StatefulWidget {
  final List<YouTubeVideoItem> videos;

  const YouTubeVideoListPage({
    super.key,
    required this.videos,
  });

  @override
  State<YouTubeVideoListPage> createState() => _YouTubeVideoListPageState();
}

class _YouTubeVideoListPageState extends State<YouTubeVideoListPage> {

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('YouTube Video List'),
        backgroundColor: Colors.redAccent,
      ),
      body: ListView.builder(
        itemCount: widget.videos.length,
        itemBuilder: (context, index) {
          final id = widget.videos[index].videoId;

          return ExpansionTile(
            title: Text(widget.videos[index].title),
            collapsedBackgroundColor: Colors.grey[200],
            textColor: Colors.black,
            iconColor: Colors.redAccent,
            childrenPadding: const EdgeInsets.all(8),
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: YouTubeSimpleScreen(videoId: id,),
              ),
            ],
          );
        },
      ),
    );
  }
}
