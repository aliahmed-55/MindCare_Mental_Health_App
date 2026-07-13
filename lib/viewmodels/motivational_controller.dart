import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import 'package:mindcare_chatbot/data/motivational_card_data.dart';
import 'package:mindcare_chatbot/models/motivational_card_model.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';

class MotivationalController extends GetxController {
  final box = GetStorage();

  var selectedTab = 'All'.obs;
  var currentIndex = 0.obs;
  var recentQuotes = <MotivationalCardModel>[].obs;
  var favoriteQuotes = <MotivationalCardModel>[].obs;
  var filteredQuotes = <MotivationalCardModel>[].obs;
  var playlistQuotes = <MotivationalCardModel>[].obs;
  var allQuotes = <MotivationalCardModel>[].obs;

  var isLoading = false.obs;
  var isOfflineMode = false.obs;

  Worker? _moodWorker;

  List<String> get tabs => [
    'All',
    'Motivation',
    'Self-Care',
    'Positivity',
    'Strength',
    'Healing',
    'Hope',
  ];

  final Map<String, List<String>> _tagKeywords = {
    'Self-Care': [
      'self',
      'care',
      'health',
      'rest',
      'mind',
      'body',
      'soul',
      'peace',
      'calm',
    ],
    'Healing': ['heal', 'pain', 'wound', 'recover', 'broken', 'hurt', 'grief'],
    'Hope': [
      'hope',
      'light',
      'dream',
      'tomorrow',
      'future',
      'believe',
      'faith',
    ],
    'Strength': [
      'strong',
      'strength',
      'courage',
      'brave',
      'power',
      'overcome',
      'endure',
    ],
    'Positivity': [
      'positive',
      'happy',
      'joy',
      'smile',
      'good',
      'bright',
      'sunshine',
    ],
    'Motivation': [
      'success',
      'work',
      'hustle',
      'goal',
      'achieve',
      'great',
      'do',
      'start',
    ],
  };

  final List<List<Color>> _gradients = [
    [Color(0xFF51A4E1), Color(0xFFBAEED7)],
    [Color(0xFF70D696), Color(0xFFBBF2CD)],
    [Color(0xFFF7AA5A), Color(0xFFFB897B)],
    [Color(0xFFB195F5), Color(0xFF5599E3)],
    [Color(0xFFFF7E5F), Color(0xFFFEB47B)],
    [Color(0xFFFFD93D), Color(0xFFF9A826)],
    [Color(0xFFFAD961), Color(0xFFF76B1C)],
    [Color(0xFFA8E063), Color(0xFF56AB2F)],
    [Color(0xFFB993D6), Color(0xFF8CA6DB)],
    [Color(0xFFE0EAFC), Color(0xFFCFDEF3)],
    [Color(0xFFFBC2EB), Color(0xFFA6C1EE)],
    [Color(0xFF00B4DB), Color(0xFF0083B0)],
    [Color(0xFFFC5C7D), Color(0xFF6A82FB)],
    [Color(0xFF4A00E0), Color(0xFF8E2DE2)],
    [Color(0xFFFDC830), Color(0xFFF37335)],
  ];

  @override
  void onInit() {
    super.onInit();
    _setupMoodAutomation();
    fetchQuotes();
  }

  String _assignTag(String quoteText) {
    final lower = quoteText.toLowerCase();

    for (final entry in _tagKeywords.entries) {
      for (final keyword in entry.value) {
        if (lower.contains(keyword)) {
          return entry.key;
        }
      }
    }

    return 'Motivation';
  }

  Future<List<MotivationalCardModel>> _fetchFromApi() async {
    final List<MotivationalCardModel> quotes = [];

    for (int skip = 0; skip < 90; skip += 30) {
      try {
        final response = await http
            .get(Uri.parse('https://dummyjson.com/quotes?limit=30&skip=$skip'))
            .timeout(const Duration(seconds: 8));

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final List<dynamic> list = data['quotes'];

          for (int i = 0; i < list.length; i++) {
            final item = list[i];

            final q = item['quote']?.toString() ?? '';
            final a = item['author']?.toString() ?? 'Unknown';

            if (q.isEmpty) continue;

            quotes.add(
              MotivationalCardModel(
                id: 'dj_${skip + i}',
                title: '"$q"',
                description: '— $a',
                tag: _assignTag(q),
                gradientColors: _gradients[(skip + i) % _gradients.length],
              ),
            );
          }
        }
      } catch (e) {
        continue;
      }
    }

    return quotes;
  }

  Future<void> fetchQuotes() async {
    isLoading.value = true;

    final cached = _loadFromCache();

    if (cached.isNotEmpty) {
      allQuotes.assignAll(cached);
      _applyFilter();
      _restoreUserData();
      _applyLatestMoodToQuotes();
    }

    try {
      final apiQuotes = await _fetchFromApi();

      if (apiQuotes.isNotEmpty) {
        final merged = _mergeWithLocal(apiQuotes);

        allQuotes.assignAll(merged);
        _applyFilter();
        _saveToCache(merged);

        isOfflineMode.value = false;

        _restoreUserData();
        _applyLatestMoodToQuotes();
      } else {
        _useOfflineFallback(cached);
      }
    } catch (e) {
      _useOfflineFallback(cached);
    } finally {
      isLoading.value = false;
    }
  }

  List<MotivationalCardModel> _mergeWithLocal(
    List<MotivationalCardModel> apiQuotes,
  ) {
    final merged = [...apiQuotes];

    for (final local in localFallbackQuotes) {
      final exists = merged.any(
        (q) => q.title.toLowerCase() == local.title.toLowerCase(),
      );

      if (!exists) {
        merged.add(local);
      }
    }

    return merged;
  }

  void _useOfflineFallback(List<MotivationalCardModel> cached) {
    isOfflineMode.value = true;

    if (cached.isNotEmpty) {
      allQuotes.assignAll(cached);
    } else {
      allQuotes.assignAll(localFallbackQuotes);
    }

    _applyFilter();
    _restoreUserData();
    _applyLatestMoodToQuotes();
  }

  void _applyFilter() {
    if (selectedTab.value == 'All') {
      filteredQuotes.assignAll(allQuotes);
    } else {
      filteredQuotes.assignAll(
        allQuotes.where((q) => q.tag == selectedTab.value).toList(),
      );
    }

    if (currentIndex.value >= filteredQuotes.length) {
      currentIndex.value = 0;
    }
  }

  void changeTab(String tab) {
    selectedTab.value = tab;
    _applyFilter();
  }

  void _setupMoodAutomation() {
    try {
      final moodController = Get.isRegistered<MoodController>()
          ? Get.find<MoodController>()
          : Get.put(MoodController());

      _moodWorker = ever(moodController.moodHistory, (_) {
        _applyLatestMoodToQuotes();
      });

      Future.delayed(const Duration(milliseconds: 700), () {
        _applyLatestMoodToQuotes();
      });
    } catch (e) {
      print('Mood quotes automation error: $e');
    }
  }

  void _applyLatestMoodToQuotes() {
    try {
      if (!Get.isRegistered<MoodController>()) return;

      final moodController = Get.find<MoodController>();

      if (moodController.moodHistory.isEmpty) return;

      final history = moodController.moodHistory.toList()
        ..sort((a, b) => b.date.compareTo(a.date));

      final latest = history.first;

      final mood = latest.mood.toLowerCase();
      final triggers = latest.triggers.join(' ').toLowerCase();

      String tab = 'Motivation';

      if (triggers.contains('stress') ||
          triggers.contains('anxiety') ||
          triggers.contains('sleep') ||
          triggers.contains('health')) {
        tab = 'Self-Care';
      } else if (mood.contains('very sad')) {
        tab = 'Hope';
      } else if (mood.contains('sad')) {
        tab = 'Healing';
      } else if (mood.contains('neutral')) {
        tab = 'Self-Care';
      } else if (mood.contains('very happy')) {
        tab = 'Motivation';
      } else if (mood.contains('happy')) {
        tab = 'Positivity';
      }

      if (!tabs.contains(tab)) {
        tab = 'Motivation';
      }

      selectedTab.value = tab;
      currentIndex.value = 0;
      _applyFilter();
    } catch (e) {
      print('Apply quotes mood error: $e');
    }
  }

  void nextQuote() {
    if (filteredQuotes.isEmpty) return;

    final quote = filteredQuotes[currentIndex.value];

    if (!recentQuotes.any((q) => q.id == quote.id)) {
      recentQuotes.insert(0, quote);

      if (recentQuotes.length > 10) {
        recentQuotes.removeLast();
      }

      saveRecent();
    }

    currentIndex.value = (currentIndex.value + 1) % filteredQuotes.length;
  }

  void toggleFavorite() {
    if (filteredQuotes.isEmpty) return;

    final quote = filteredQuotes[currentIndex.value];

    if (favoriteQuotes.any((q) => q.id == quote.id)) {
      favoriteQuotes.removeWhere((q) => q.id == quote.id);
      Get.snackbar('Removed', 'Quote removed from favorites');
    } else {
      favoriteQuotes.add(quote);
      Get.snackbar('Added', 'Quote added to favorites');
    }

    saveFavorites();
  }

  void togglePlaylist() {
    if (filteredQuotes.isEmpty) return;

    final quote = filteredQuotes[currentIndex.value];

    if (playlistQuotes.any((q) => q.id == quote.id)) {
      playlistQuotes.removeWhere((q) => q.id == quote.id);
      Get.snackbar('Removed', 'Quote removed from playlist');
    } else {
      playlistQuotes.add(quote);
      Get.snackbar('Added', 'Quote added to playlist');
    }

    savePlaylist();
  }

  void _saveToCache(List<MotivationalCardModel> quotes) {
    try {
      final data = quotes.map((q) => q.toJson()).toList();
      box.write('cached_quotes', data);
    } catch (_) {}
  }

  List<MotivationalCardModel> _loadFromCache() {
    try {
      final data = box.read<List>('cached_quotes');

      if (data != null && data.isNotEmpty) {
        return data
            .map(
              (e) =>
                  MotivationalCardModel.fromJson(Map<String, dynamic>.from(e)),
            )
            .toList();
      }
    } catch (_) {}

    return [];
  }

  void _restoreUserData() {
    loadRecent();
    loadFavorites();
    loadPlaylist();
  }

  void saveRecent() {
    box.write('recent', recentQuotes.map((e) => e.id).toList());
  }

  void loadRecent() {
    final List<String>? ids = box.read('recent');

    if (ids != null) {
      recentQuotes.assignAll(
        allQuotes.where((q) => ids.contains(q.id)).toList(),
      );
    }
  }

  void saveFavorites() {
    box.write('favorites', favoriteQuotes.map((e) => e.id).toList());
  }

  void loadFavorites() {
    final List<String>? ids = box.read('favorites');

    if (ids != null) {
      favoriteQuotes.assignAll(
        allQuotes.where((q) => ids.contains(q.id)).toList(),
      );
    }
  }

  void savePlaylist() {
    box.write('playlist', playlistQuotes.map((e) => e.id).toList());
  }

  void loadPlaylist() {
    final List<String>? ids = box.read('playlist');

    if (ids != null) {
      playlistQuotes.assignAll(
        allQuotes.where((q) => ids.contains(q.id)).toList(),
      );
    }
  }

  @override
  void onClose() {
    _moodWorker?.dispose();
    super.onClose();
  }
}
