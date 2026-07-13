// lib/viewmodels/video_controller.dart

import 'package:get/get.dart';
import 'package:dio/dio.dart';
import '../models/video_model.dart';

class VideoController extends GetxController {
  final _dio = Dio();

  // Apna YouTube API key yahan paste karo
  final String _apiKey = 'AIzaSyCHCxwjoU89EKzNGMShbzKXolWxtzQGn4E';

  var videoList = <VideoModel>[].obs;
  var isLoading = false.obs;
  var errorMessage = ''.obs;

  // Har tab ke liye alag search query
  final Map<String, String> _categoryQueries = {
    'All': 'mindfulness meditation mental health',
    'Meditation': 'guided meditation for beginners',
    'Relaxation': 'relaxation music stress relief',
    'Breathwork': 'breathing exercises anxiety relief',
    'Sleep': 'sleep meditation music deep sleep',
    'Depression': 'depression relief meditation music',
    'Anxiety': 'anxiety relief calm music',
    'Stress': 'stress relief meditation',
  };

  @override
  void onInit() {
    super.onInit();
    fetchVideos('All');
  }

  Future<void> fetchVideos(String category) async {
    try {
      isLoading(true);
      errorMessage('');
      videoList.clear();

      final query = _categoryQueries[category] ?? 'mindfulness meditation';

      final response = await _dio.get(
        'https://www.googleapis.com/youtube/v3/search',
        queryParameters: {
          'part': 'snippet',
          'q': query,
          'type': 'video',
          'maxResults': 6, // 6 videos per category
          'relevanceLanguage': 'en',
          'videoCategoryId': '26', // Howto & Style
          'key': _apiKey,
        },
      );

      if (response.statusCode == 200) {
        final items = response.data['items'] as List;
        videoList.assignAll(
          items
              .map((item) => VideoModel.fromJson(item))
              .where((v) => v.videoId.isNotEmpty)
              .toList(),
        );
      }
    } catch (e) {
      errorMessage('Videos load nahi hue');
      print('YouTube API error: $e');
    } finally {
      isLoading(false);
    }
  }
}
