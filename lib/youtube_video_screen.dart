import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class YouTubeSimpleScreen extends StatefulWidget {
  final String videoId; // 👈 parametro in ingresso

  const YouTubeSimpleScreen({
    super.key,
    required this.videoId,
  });

  @override
  State<YouTubeSimpleScreen> createState() => _YouTubeSimpleScreenState();
}

class _YouTubeSimpleScreenState extends State<YouTubeSimpleScreen> {
  late final YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();

    _controller = YoutubePlayerController.fromVideoId(
      videoId: widget.videoId, // 👈 usa il parametro passato
      autoPlay: false,
      params: const YoutubePlayerParams(
        showFullscreenButton: true,
        enableCaption: true,
        playsInline: true,
        origin: 'https://www.youtube-nocookie.com',
      ),
    );
  }

  @override
  void dispose() {
    _controller.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return YoutubePlayerScaffold(
      enableFullScreenOnVerticalDrag: false,
      controller: _controller,
      builder: (context, player) {
        return Scaffold(
          body: Center(
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: player,
            ),
          ),
        );
      },
    );
  }
}
