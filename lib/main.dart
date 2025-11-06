import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:test_google_api/video_list_page.dart';
import 'package:test_google_api/youtube_video.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'YouTube ETA PRIME Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.red),
      home: const YouTubeChannelLoaderPage(),
    );
  }
}

class YouTubeChannelLoaderPage extends StatefulWidget {
  const YouTubeChannelLoaderPage({super.key});

  @override
  State<YouTubeChannelLoaderPage> createState() => _YouTubeChannelLoaderPageState();
}

class _YouTubeChannelLoaderPageState extends State<YouTubeChannelLoaderPage> {
  late Future<List<YouTubeVideoItem>> _videosFuture;

  static const String apiKey = 'AIzaSyDqSvo6L3Usnv-hA6nnpTCNBFJXatS6GSI';
  static const String channelUsername = '@ETAPRIME';

  @override
  void initState() {
    super.initState();
    _videosFuture = _fetchVideos();
  }

  Future<List<YouTubeVideoItem>> _fetchVideos() async {
    try {
      // Step 1️⃣: Ottieni channelId
      final channelResponse = await http.get(Uri.parse(
          'https://www.googleapis.com/youtube/v3/channels?part=id&forHandle=$channelUsername&key=$apiKey'));
      if (channelResponse.statusCode != 200) throw Exception('Errore nel recupero channelId');

      final channelData = json.decode(channelResponse.body);
      final channelId = channelData['items'][0]['id'];

      // Step 2️⃣: Ottieni playlist uploads
      final playlistResponse = await http.get(Uri.parse(
          'https://www.googleapis.com/youtube/v3/channels?part=contentDetails&id=$channelId&key=$apiKey'));
      if (playlistResponse.statusCode != 200) throw Exception('Errore nel recupero playlist');

      final playlistData = json.decode(playlistResponse.body);
      final uploadsPlaylistId =
      playlistData['items'][0]['contentDetails']['relatedPlaylists']['uploads'];

      // Step 3️⃣: Ottieni i video
      final videosResponse = await http.get(Uri.parse(
          'https://www.googleapis.com/youtube/v3/playlistItems?part=snippet&maxResults=20&playlistId=$uploadsPlaylistId&key=$apiKey'));
      if (videosResponse.statusCode != 200) throw Exception('Errore nel recupero video');

      final videosData = json.decode(videosResponse.body);
      final items = videosData['items'] as List;

      // Step 4️⃣: Crea lista con titolo e thumbnail
      return items.map((item) {
        final snippet = item['snippet'];
        return YouTubeVideoItem(
          videoId: snippet['resourceId']['videoId'],
          title: snippet['title'],
          thumbnailUrl: snippet['thumbnails']['medium']['url'],
        );
      }).toList();
    } catch (e) {
      debugPrint('Errore nel caricamento video: $e');
      return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<YouTubeVideoItem>>(
      future: _fetchVideos(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasError || snapshot.data == null || snapshot.data!.isEmpty) {
          return Scaffold(
            appBar: AppBar(title: const Text('YouTube ETA PRIME')),
            body: const Center(child: Text('Errore nel caricamento dei video')),
          );
        }

        return YouTubeVideoListPage(videos: snapshot.data!);
      },
    );
  }
}
