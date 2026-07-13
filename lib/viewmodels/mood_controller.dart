import 'dart:async';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mindcare_chatbot/viewmodels/emergency_controller.dart';
import 'package:mindcare_chatbot/services/mood_detection.dart';
import '../models/mood_model.dart';

class MoodController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GetStorage _box = GetStorage();

  // Observable list of moods
  var moodHistory = <MoodModel>[].obs;

  // Current selection
  var selectedMood = ''.obs;
  var selectedTriggers = <String>[].obs;
  var notes = ''.obs;

  // Streak & meditation (optional, keep as is)
  var streakDays = 0.obs;
  var meditationMinutesToday = 0.obs;

  var isDetecting = false.obs; // loading state
  var detectedEmotion = ''.obs;
  var aiDetectionText = ''.obs;
  final TextEditingController aiTextController = TextEditingController();

  // Stream subscription for Firestore
  StreamSubscription<QuerySnapshot>? _moodsSubscription;

  // Helper to check login status
  bool get isLoggedIn => _auth.currentUser != null;

  @override
  void onInit() {
    super.onInit();
    _loadMoods(); // load initial data
    _listenToAuthChanges();
  }

  @override
  void onClose() {
    _moodsSubscription?.cancel();
    aiTextController.dispose();
    super.onClose();
  }

  /// AI se mood detect karo aur automatically history/graph mein save karo
  Future<void> detectMoodFromText() async {
    if (aiDetectionText.value.trim().isEmpty) {
      Get.snackbar(
        'Empty Text',
        'Please describe how you feel first',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }
    final emergencyController = Get.isRegistered<EmergencyController>()
        ? Get.find<EmergencyController>()
        : Get.put(EmergencyController());

    final isCrisis = emergencyController.handleTextSafetyCheck(
      aiDetectionText.value,
    );

    if (isCrisis) {
      return;
    }

    isDetecting.value = true;
    detectedEmotion.value = '';

    final result = await MoodDetectionService.detectMood(aiDetectionText.value);

    isDetecting.value = false;

    if (result != null) {
      final mood = result['mood']?.toString() ?? 'Neutral';
      final trigger = result['trigger']?.toString() ?? 'General';
      final detected = result['detected_emotion']?.toString() ?? mood;
      final note = result['note']?.toString() ?? aiDetectionText.value;

      selectedMood.value = mood;
      detectedEmotion.value = detected;

      final newMood = MoodModel(
        mood: mood,
        triggers: [trigger],
        notes: note,
        date: DateTime.now(),
      );

      if (isLoggedIn) {
        final uid = _auth.currentUser!.uid;
        await _firestore
            .collection('users')
            .doc(uid)
            .collection('moods')
            .add(newMood.toFirestore());
      } else {
        final updatedList = [...moodHistory, newMood];
        moodHistory.value = updatedList;
        _saveToLocalCache(updatedList);
      }

      aiDetectionText.value = '';

      Get.snackbar(
        'Mood Detected',
        'Mood detected $detected and saved it as $mood',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: getMoodColor(mood).withOpacity(0.2),
        duration: const Duration(seconds: 3),
      );
    } else {
      Get.snackbar(
        'Detection Failed',
        'Could not detect mood. Please try again.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  List<String> _extractTriggersFromText(String text) {
    final t = text.toLowerCase();
    final triggers = <String>[];

    if (t.contains('stress') ||
        t.contains('stressed') ||
        t.contains('anxious') ||
        t.contains('anxiety') ||
        t.contains('overthink') ||
        t.contains('pressure')) {
      triggers.add('Stress');
    }

    if (t.contains('work') || t.contains('job') || t.contains('study')) {
      triggers.add('Work');
    }

    if (t.contains('family') || t.contains('home')) {
      triggers.add('Family');
    }

    if (t.contains('sleep') || t.contains('tired') || t.contains('insomnia')) {
      triggers.add('Sleep');
    }

    if (t.contains('health') || t.contains('sick') || t.contains('pain')) {
      triggers.add('Health');
    }

    if (t.contains('relationship') ||
        t.contains('breakup') ||
        t.contains('heartbroken')) {
      triggers.add('Relationships');
    }

    return triggers.isEmpty ? ['AI Detection'] : triggers;
  }

  void updateAiText(String text) {
    aiDetectionText.value = text;
  }

  void selectMood(String mood) {
    selectedMood.value = mood;
  }

  void toggleTrigger(String trigger) {
    if (selectedTriggers.contains(trigger)) {
      selectedTriggers.remove(trigger);
    } else {
      selectedTriggers.add(trigger);
    }
  }

  void updateNotes(String text) {
    notes.value = text;
  }

  // ---------- Auth State Listener ----------
  void _listenToAuthChanges() {
    _auth.authStateChanges().listen((user) {
      if (user != null) {
        // User logged in → switch to Firestore
        _switchToFirestore();
      } else {
        // User logged out → switch to local storage
        _switchToLocalStorage();
      }
    });
  }

  // ---------- Firestore Sync ----------
  void _switchToFirestore() {
    // Cancel previous subscription if any
    _moodsSubscription?.cancel();

    final uid = _auth.currentUser!.uid;
    final query = _firestore
        .collection('users')
        .doc(uid)
        .collection('moods')
        .orderBy('date', descending: true);

    _moodsSubscription = query.snapshots().listen(
      (snapshot) {
        final List<MoodModel> loaded = [];
        for (var doc in snapshot.docs) {
          loaded.add(MoodModel.fromFirestore(doc));
        }
        moodHistory.value = loaded;
        // Cache to local storage for offline access
        _saveToLocalCache(loaded);
      },
      onError: (error) {
        print('Firestore listen error: $error');
        // Fallback to local cache if error
        _loadFromLocalCache();
      },
    );
  }

  void _switchToLocalStorage() {
    _moodsSubscription?.cancel();
    _loadFromLocalCache();
  }

  // ---------- Local Storage Helpers ----------
  void _saveToLocalCache(List<MoodModel> moods) {
    final List<Map<String, dynamic>> data = moods
        .map((m) => m.toLocalMap())
        .toList();
    _box.write('moodHistory', data);
  }

  void _loadFromLocalCache() {
    final data = _box.read<List>('moodHistory');
    if (data != null) {
      moodHistory.value = data
          .map((item) => MoodModel.fromLocalMap(item))
          .toList();
    } else {
      moodHistory.clear();
    }
  }

  // Main load method: decides based on login status
  void _loadMoods() {
    if (isLoggedIn) {
      _switchToFirestore();
    } else {
      _switchToLocalStorage();
    }
  }

  // ---------- Shared Save Helper ----------
  Future<void> _saveMoodEntry({
    required String mood,
    required List<String> triggers,
    required String notes,
  }) async {
    final newMood = MoodModel(
      mood: mood,
      triggers: triggers,
      notes: notes,
      date: DateTime.now(),
    );

    if (isLoggedIn) {
      final uid = _auth.currentUser!.uid;
      await _firestore
          .collection('users')
          .doc(uid)
          .collection('moods')
          .add(newMood.toFirestore())
          .catchError((e) {
            Get.snackbar('Error', 'Could not save to cloud: $e');
          });
    } else {
      final updatedList = [...moodHistory, newMood];
      moodHistory.value = updatedList;
      _saveToLocalCache(updatedList);
    }
  }

  // ---------- Save Mood ----------
  void saveMood() async {
    if (selectedMood.value.isEmpty) {
      Get.snackbar('Error', 'Please select a mood');
      return;
    }

    await _saveMoodEntry(
      mood: selectedMood.value,
      triggers: selectedTriggers.toList(),
      notes: notes.value,
    );

    selectedMood.value = '';
    selectedTriggers.clear();
    notes.value = '';

    Get.snackbar('Success', 'Mood saved');
  }

  // ---------- Delete Mood ----------
  void deleteMood(MoodModel mood) {
    if (isLoggedIn && mood.id != null) {
      final uid = _auth.currentUser!.uid;
      _firestore
          .collection('users')
          .doc(uid)
          .collection('moods')
          .doc(mood.id)
          .delete()
          .catchError((e) {
            Get.snackbar('Error', 'Could not delete from cloud');
          });
    } else {
      // Delete from local list
      final updatedList = moodHistory.where((m) => m != mood).toList();
      moodHistory.value = updatedList;
      _saveToLocalCache(updatedList);
      Get.snackbar('Deleted', 'Mood removed');
    }
  }

  // Existing confirmDelete (calls deleteMood)
  void confirmDelete(int index) {
    final mood = moodHistory[index];
    Get.defaultDialog(
      title: 'Delete Mood',
      titleStyle: const TextStyle(color: Colors.red),
      middleText: 'Are you sure you want to delete this entry?',
      textConfirm: 'Yes',
      textCancel: 'No',
      confirmTextColor: Colors.white,
      onConfirm: () {
        Get.back();
        deleteMood(mood);
      },
    );
  }

  // ---------- Helper Methods (unchanged) ----------
  String getMoodImage(String mood) {
    switch (mood) {
      case 'Very Sad':
        return 'assets/images/very-sad.png';
      case 'Sad':
        return 'assets/images/sad-face.png';
      case 'Neutral':
        return 'assets/images/neutral-face.png';
      case 'Happy':
        return 'assets/images/happiness.png';
      case 'Very Happy':
        return 'assets/images/very-happy.png';
      default:
        return 'assets/images/neutral-face.png';
    }
  }

  Color getMoodColor(String mood) {
    switch (mood) {
      case 'Very Sad':
        return Colors.red;
      case 'Sad':
        return Colors.orange;
      case 'Neutral':
        return Colors.amber;
      case 'Happy':
        return Colors.green;
      case 'Very Happy':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  int getMoodScore(String mood) {
    switch (mood) {
      case 'Very Sad':
        return 1;
      case 'Sad':
        return 2;
      case 'Neutral':
        return 3;
      case 'Happy':
        return 4;
      case 'Very Happy':
        return 5;
      default:
        return 3;
    }
  }

  List<MoodModel> get weeklyMoods {
    final now = DateTime.now();
    return moodHistory
        .where((m) => m.date.isAfter(now.subtract(const Duration(days: 7))))
        .toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  double get weeklyAverage {
    final moods = weeklyMoods;
    if (moods.isEmpty) return 0;
    final scores = moods.map((m) => getMoodScore(m.mood)).toList();
    return scores.reduce((a, b) => a + b) / scores.length;
  }

  double get weeklyImprovement {
    final moods = weeklyMoods;
    if (moods.length < 2) return 0;
    final first = getMoodScore(moods.first.mood);
    final last = getMoodScore(moods.last.mood);
    if (first == 0) return 0;
    return ((last - first) / first) * 100;
  }

  int get todayMoodCount {
    final today = DateTime.now();
    return moodHistory
        .where(
          (m) =>
              m.date.year == today.year &&
              m.date.month == today.month &&
              m.date.day == today.day,
        )
        .length;
  }

  int get currentStreak => streakDays.value;
  int get todayMeditationMinutes => meditationMinutesToday.value;
}
