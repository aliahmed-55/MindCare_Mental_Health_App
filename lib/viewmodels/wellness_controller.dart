import 'dart:async';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import '../models/exercise_card_model.dart';
import '../models/video_model.dart';
import '../data/exercise_card_data.dart';
import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';

class WellnessController extends GetxController {
  final box = GetStorage();
  final _firestore = FirebaseFirestore.instance;
  final _dio = Dio();

  AudioPlayer _player = AudioPlayer();
  bool _isPlayerReady = false;

  final String _apiKey = dotenv.env['YOUTUBE_API_KEY'] ?? '';

  Timer? _minuteTimer;
  int _secondsListened = 0;

  var selectedTabIndex = 0.obs;

  var completedActivities = 0.obs;
  var totalMinutes = 0.obs;

  var filteredList = <ExerciseCardModel>[].obs;
  var recommendedActivity = Rxn<ExerciseCardModel>();
  late Map<String, List<ExerciseCardModel>> activitiesByCategory;

  var videoList = <VideoModel>[].obs;
  var isVideoLoading = false.obs;
  var videoError = ''.obs;

  var meditationMinutesToday = 0.obs;
  int get todayMeditationMinutes => meditationMinutesToday.value;

  var isPlaying = false.obs;
  var isAudioLoading = false.obs;
  var currentPosition = Duration.zero.obs;
  var totalDuration = Duration.zero.obs;
  var currentPlayingId = ''.obs;
  var isLoadingFromFirestore = false.obs;

  Worker? _moodWorker;

  final tabs = [
    'All',
    'Meditation',
    'Relaxation',
    'Breathwork',
    'Sleep',
    'Depression',
    'Anxiety',
    'Stress',
  ];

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

    _initPlayer();
    _checkDailyReset();

    completedActivities.value = box.read('completed') ?? 0;
    totalMinutes.value = box.read('minutes') ?? 0;

    filteredList.assignAll(exerciseList);
    _groupActivitiesByCategory();
    generateRecommendation();

    changeTab(0);

    loadActivitiesFromFirestore();

    _setupMoodAutomation();
  }

  void _initPlayer() {
    _player = AudioPlayer();
    _isPlayerReady = true;
    _listenToAudioPlayer();
  }

  void _checkDailyReset() {
    final today = DateTime.now();
    final todayStr = '${today.year}-${today.month}-${today.day}';
    final savedDate = box.read('lastActiveDate') ?? '';

    if (savedDate != todayStr) {
      box.write('completed', 0);
      box.write('minutes', 0);
      box.write('lastActiveDate', todayStr);
      completedActivities.value = 0;
      totalMinutes.value = 0;
    }
  }

  void _saveTodayDate() {
    final today = DateTime.now();
    box.write('lastActiveDate', '${today.year}-${today.month}-${today.day}');
  }

  void _listenToAudioPlayer() {
    _player.onPositionChanged.listen((pos) {
      currentPosition.value = pos;
    });

    _player.onDurationChanged.listen((dur) {
      totalDuration.value = dur;
    });

    _player.onPlayerStateChanged.listen((state) {
      if (state == PlayerState.playing) {
        _startMinuteTimer();
      } else {
        _stopMinuteTimer();
      }
      isPlaying.value = state == PlayerState.playing;
    });

    _player.onPlayerComplete.listen((_) {
      isPlaying(false);
      currentPosition.value = Duration.zero;
      _stopMinuteTimer();

      if (_secondsListened > 0) {
        final extraMinutes = (_secondsListened / 60).ceil();
        totalMinutes.value += extraMinutes;
        box.write('minutes', totalMinutes.value);
        _secondsListened = 0;
      }

      completedActivities.value++;
      box.write('completed', completedActivities.value);
      _saveTodayDate();

      Get.snackbar(
        'Activity Complete!',
        'Great job! Keep it up.',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade100,
      );
    });
  }

  void _startMinuteTimer() {
    _minuteTimer?.cancel();
    _minuteTimer = Timer.periodic(const Duration(seconds: 60), (_) {
      totalMinutes.value++;
      box.write('minutes', totalMinutes.value);
      _saveTodayDate();
    });
  }

  void _stopMinuteTimer() {
    _minuteTimer?.cancel();
    _minuteTimer = null;
  }

  Future<void> loadActivitiesFromFirestore() async {
    try {
      isLoadingFromFirestore(true);

      final snapshot = await _firestore
          .collection('wellness_activities')
          .orderBy('orderIndex')
          .get();

      if (snapshot.docs.isEmpty) return;

      final firestoreList = snapshot.docs
          .map((doc) => ExerciseCardModel.fromFirestore(doc.data()))
          .toList();

      filteredList.assignAll(firestoreList);
      _groupActivitiesByCategory();
      generateRecommendation();
      changeTab(selectedTabIndex.value);

      _applyLatestMoodToWellness();
    } catch (e) {
      print('Firestore error: $e');
    } finally {
      isLoadingFromFirestore(false);
    }
  }

  Future<void> fetchVideos(String category) async {
    try {
      isVideoLoading.value = true;
      videoError.value = '';
      videoList.clear();

      final query =
          _categoryQueries[category] ?? 'mindfulness meditation mental health';

      Map<String, dynamic> params = {
        'part': 'snippet',
        'q': query,
        'type': 'video',
        'maxResults': 6,
        'relevanceLanguage': 'en',
        'safeSearch': 'strict',
        'videoCategoryId': '26',
        'key': _apiKey,
      };

      var response = await _dio.get(
        'https://www.googleapis.com/youtube/v3/search',
        queryParameters: params,
      );

      if (response.statusCode == 200) {
        final data = response.data;

        if (data == null || data['items'] == null || data['items'] is! List) {
          videoError.value = 'Videos could not be loaded';
          return;
        }

        List items = data['items'];

        List<VideoModel> parsedVideos = items
            .map((item) => VideoModel.fromJson(Map<String, dynamic>.from(item)))
            .where((v) => v.videoId.isNotEmpty)
            .toList();

        if (parsedVideos.isEmpty) {
          params.remove('videoCategoryId');

          response = await _dio.get(
            'https://www.googleapis.com/youtube/v3/search',
            queryParameters: params,
          );

          if (response.statusCode == 200 &&
              response.data != null &&
              response.data['items'] is List) {
            items = response.data['items'];

            parsedVideos = items
                .map(
                  (item) =>
                      VideoModel.fromJson(Map<String, dynamic>.from(item)),
                )
                .where((v) => v.videoId.isNotEmpty)
                .toList();
          }
        }

        if (parsedVideos.isEmpty) {
          videoError.value = 'No videos found';
        } else {
          videoList.assignAll(parsedVideos);
        }
      } else {
        videoError.value = 'Videos could not be loaded';
        print('YouTube API status code: ${response.statusCode}');
        print('YouTube API response: ${response.data}');
      }
    } on DioException catch (e) {
      videoError.value = 'Videos could not be loaded';

      print('YouTube API Dio error: ${e.message}');
      print('YouTube API status: ${e.response?.statusCode}');
      print('YouTube API response: ${e.response?.data}');
    } catch (e) {
      videoError.value = 'Videos could not be loaded';
      print('YouTube API error: $e');
    } finally {
      isVideoLoading.value = false;
    }
  }

  void changeTab(int index) {
    if (index < 0 || index >= tabs.length) return;

    selectedTabIndex.value = index;

    final selectedCategory = tabs[index];

    filteredList.assignAll(
      activitiesByCategory[selectedCategory] ??
          activitiesByCategory['All'] ??
          [],
    );

    generateRecommendation();

    fetchVideos(selectedCategory);
  }

  Future<void> playAudio(ExerciseCardModel activity) async {
    if (activity.cloudinaryUrl == null || activity.cloudinaryUrl!.isEmpty) {
      Get.snackbar(
        'Audio Not Available',
        'This activity does not have an audio file',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    if (isAudioLoading.value) return;

    if (!_isPlayerReady) {
      _initPlayer();
      await Future.delayed(const Duration(milliseconds: 300));
    }

    try {
      if (currentPlayingId.value == activity.title) {
        if (isPlaying.value) {
          await _player.pause();
        } else {
          await _player.resume();
        }
        return;
      }

      isAudioLoading(true);
      currentPlayingId.value = activity.title;
      _secondsListened = 0;

      await _player.stop();
      await Future.delayed(const Duration(milliseconds: 200));
      await _player.play(UrlSource(activity.cloudinaryUrl!));
    } catch (e) {
      print('Audio error: $e');
      _isPlayerReady = false;
      currentPlayingId.value = '';
      isPlaying(false);

      Get.snackbar(
        'Error',
        'Audio could not be played, please try again',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isAudioLoading(false);
    }
  }

  void togglePlay() {
    if (isPlaying.value) {
      _player.pause();
    } else {
      _player.resume();
    }
  }

  void pauseAudio() {
    _player.pause();
  }

  void seekTo(Duration position) {
    _player.seek(position);
  }

  void completeActivity(int minutes) {
    completedActivities.value++;
    totalMinutes.value += minutes;
    box.write('completed', completedActivities.value);
    box.write('minutes', totalMinutes.value);
    _saveTodayDate();
  }

  void generateRecommendation() {
    if (filteredList.isNotEmpty) {
      final shuffled = List<ExerciseCardModel>.from(filteredList)..shuffle();
      recommendedActivity.value = shuffled.first;
    }
  }

  void _setupMoodAutomation() {
    try {
      final moodController = Get.isRegistered<MoodController>()
          ? Get.find<MoodController>()
          : Get.put(MoodController());

      _moodWorker = ever(moodController.moodHistory, (_) {
        _applyLatestMoodToWellness();
      });

      Future.delayed(const Duration(milliseconds: 500), () {
        _applyLatestMoodToWellness();
      });
    } catch (e) {
      print('Mood wellness automation error: $e');
    }
  }

  void _applyLatestMoodToWellness() {
    try {
      if (!Get.isRegistered<MoodController>()) return;

      final moodController = Get.find<MoodController>();

      if (moodController.moodHistory.isEmpty) return;

      final history = moodController.moodHistory.toList()
        ..sort((a, b) => b.date.compareTo(a.date));

      final latest = history.first;
      final mood = latest.mood.toLowerCase();
      final triggers = latest.triggers.join(' ').toLowerCase();

      String category = 'All';

      if (triggers.contains('stress')) {
        category = 'Stress';
      } else if (triggers.contains('anxiety') || triggers.contains('anxious')) {
        category = 'Anxiety';
      } else if (triggers.contains('sleep') || triggers.contains('tired')) {
        category = 'Sleep';
      } else if (mood.contains('very sad')) {
        category = 'Depression';
      } else if (mood.contains('sad')) {
        category = 'Relaxation';
      } else if (mood.contains('neutral')) {
        category = 'Meditation';
      } else if (mood.contains('very happy')) {
        category = 'All';
      } else if (mood.contains('happy')) {
        category = 'All';
      }

      if (!tabs.contains(category)) {
        category = 'All';
      }

      final index = tabs.indexOf(category);

      if (index >= 0 && selectedTabIndex.value != index) {
        changeTab(index);
      }

      final moodList = activitiesByCategory[category] ?? [];

      if (moodList.isNotEmpty) {
        recommendedActivity.value = moodList.first;
      } else if (filteredList.isNotEmpty) {
        recommendedActivity.value = filteredList.first;
      }
    } catch (e) {
      print('Apply wellness mood error: $e');
    }
  }

  void _groupActivitiesByCategory() {
    activitiesByCategory = {};

    for (var activity in filteredList) {
      for (var tag in activity.tags) {
        if (!activitiesByCategory.containsKey(tag.name)) {
          activitiesByCategory[tag.name] = [];
        }
        activitiesByCategory[tag.name]!.add(activity);
      }
    }

    activitiesByCategory['All'] = filteredList.toList();
  }

  void simulateSessionComplete() {
    meditationMinutesToday.value += 5;
  }

  @override
  void onClose() {
    _moodWorker?.dispose();
    _stopMinuteTimer();
    _isPlayerReady = false;
    _player.dispose();
    super.onClose();
  }
}
