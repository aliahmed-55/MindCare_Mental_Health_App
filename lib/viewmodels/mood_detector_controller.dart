import 'dart:io';
import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:google_ml_kit/google_ml_kit.dart';
import 'package:image/image.dart' as img;
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:mindcare_chatbot/viewmodels/mood_controller.dart';
import 'package:mindcare_chatbot/models/mood_model.dart';

// ─────────────────────────────────────────────
//  Detection step enum
// ─────────────────────────────────────────────
enum DetectionStep { idle, facial, quiz, result }

// ─────────────────────────────────────────────
//  MoodDetectorController
// ─────────────────────────────────────────────
class MoodDetectorController extends GetxController {
  // ── TFLite & Face Detector ─────────────────
  Interpreter? _interpreter;
  FaceDetector? _faceDetector;
  List<String> _labels = [];

  // ── Observables ────────────────────────────
  final currentStep = DetectionStep.idle.obs;
  final selectedImage = Rxn<File>();
  final isProcessing = false.obs;
  final isModelsReady = false.obs;

  // Facial result (raw from model)
  final facialEmotion = ''.obs; // e.g. "angry", "happy"
  final facialConfidence = 0.0.obs; // 0-1

  // Quiz answers  (0-based index, -1 = not answered)
  final selfMoodIndex = (-1).obs; // 0=Very Sad … 4=Very Happy
  final sleepIndex = (-1).obs; // 0=Very Bad … 4=Very Good
  final energyIndex = (-1).obs; // 0=Very Low … 4=Very High

  // Final combined result
  final finalMood = ''.obs;
  final finalScore = 0.0.obs;
  final moodReason = ''.obs;
  final isSaved = false.obs;

  // Error state
  final errorText = ''.obs;

  // ── Quiz option labels ──────────────────────
  final selfMoodOptions = [
    '😢 Very Sad',
    '😕 Sad',
    '😐 Neutral',
    '🙂 Happy',
    '😄 Very Happy',
  ];
  final sleepOptions = [
    '😴 Very Bad',
    '😪 Bad',
    '😐 Okay',
    '😊 Good',
    '🌟 Great',
  ];
  final energyOptions = [
    '🔴 Very Low',
    '🟠 Low',
    '🟡 Medium',
    '🟢 High',
    '⚡ Very High',
  ];

  // ── Firestore / Auth ───────────────────────
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  // ── Label → MoodController mood mapping ────
  // Facial model labels → app mood names
  static const Map<String, String> _emotionToMood = {
    'angry': 'Very Sad', // gussa = bohat zyada dukh
    'disgust': 'Sad', // nafrat/bekarari = udaas
    'fear': 'Sad', // dar = udaas/anxious
    'sad': 'Sad', // seedha udaas
    'neutral': 'Neutral', // normal
    'surprise': 'Happy', // hairat = positive mostly
    'happy': 'Very Happy', // khush = bohat khush
  };

  // ─────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    _initModels();
  }

  @override
  void onClose() {
    _interpreter?.close();
    _faceDetector?.close();
    super.onClose();
  }

  // ─────────────────────────────────────────────
  //  Model Initialization
  // ─────────────────────────────────────────────
  Future<void> _initModels() async {
    try {
      _interpreter = await Interpreter.fromAsset('assets/emotion_model.tflite');

      final labelString = await rootBundle.loadString('assets/labels.txt');
      _labels = labelString
          .split('\n')
          .map((l) => l.trim().toLowerCase())
          .where((l) => l.isNotEmpty)
          .toList();

      final options = FaceDetectorOptions(
        enableClassification: false,
        performanceMode: FaceDetectorMode.accurate,
      );
      _faceDetector = GoogleMlKit.vision.faceDetector(options);

      isModelsReady.value = true;
    } catch (e) {
      errorText.value = 'Model load failed: $e';
    }
  }

  // ─────────────────────────────────────────────
  //  Image Picking
  // ─────────────────────────────────────────────
  Future<void> pickImage(ImageSource source) async {
    if (!isModelsReady.value) {
      Get.snackbar(
        'Not Ready',
        'Models are still loading. Please wait.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile == null) return;

    // Reset state
    _resetState();
    selectedImage.value = File(pickedFile.path);
    currentStep.value = DetectionStep.facial;

    await _runFacialDetection(selectedImage.value!);
  }

  void _resetState() {
    facialEmotion.value = '';
    facialConfidence.value = 0.0;
    selfMoodIndex.value = -1;
    sleepIndex.value = -1;
    energyIndex.value = -1;
    finalMood.value = '';
    finalScore.value = 0.0;
    moodReason.value = '';
    isSaved.value = false;
    errorText.value = '';
  }

  // ─────────────────────────────────────────────
  //  Step 1 — Facial Detection
  // ─────────────────────────────────────────────
  Future<void> _runFacialDetection(File imageFile) async {
    isProcessing.value = true;
    errorText.value = '';

    try {
      // 1. Face detection
      final inputImage = InputImage.fromFile(imageFile);
      final faces = await _faceDetector!.processImage(inputImage);

      if (faces.isEmpty) {
        errorText.value =
            'No face detected. Please use a clear front-facing photo.';
        isProcessing.value = false;
        return;
      }

      // 2. Crop face region with padding
      final box = faces.first.boundingBox;
      final bytes = await imageFile.readAsBytes();
      final originalImage = img.decodeImage(bytes);

      if (originalImage == null) {
        errorText.value = 'Could not read image. Please try another photo.';
        isProcessing.value = false;
        return;
      }

      int left = box.left.toInt();
      int top = box.top.toInt();
      int right = box.right.toInt();
      int bottom = box.bottom.toInt();

      final padW = ((right - left) * 0.2).toInt();
      final padH = ((bottom - top) * 0.2).toInt();
      left = (left - padW).clamp(0, originalImage.width);
      top = (top - padH).clamp(0, originalImage.height);
      right = (right + padW).clamp(0, originalImage.width);
      bottom = (bottom + padH).clamp(0, originalImage.height);

      final cropped = img.copyCrop(
        originalImage,
        x: left,
        y: top,
        width: right - left,
        height: bottom - top,
      );
      final resized = img.copyResize(cropped, width: 96, height: 96);

      // 3. Build Float32 input [1,96,96,3]
      final input = Float32List(1 * 96 * 96 * 3);
      int idx = 0;
      for (int y = 0; y < 96; y++) {
        for (int x = 0; x < 96; x++) {
          final pixel = resized.getPixel(x, y);
          input[idx++] = pixel.r / 255.0;
          input[idx++] = pixel.g / 255.0;
          input[idx++] = pixel.b / 255.0;
        }
      }
      final inputBuffer = input.reshape([1, 96, 96, 3]);

      // 4. Run inference
      final output = List.filled(
        1 * _labels.length,
        0.0,
      ).reshape([1, _labels.length]);
      _interpreter!.run(inputBuffer, output);

      // 5. Get top result
      final prediction = List<double>.from(output[0] as List);
      final maxIdx = prediction.indexOf(
        prediction.reduce((a, b) => a > b ? a : b),
      );

      facialEmotion.value = _labels.isNotEmpty ? _labels[maxIdx] : 'neutral';
      facialConfidence.value = prediction[maxIdx];
    } catch (e) {
      errorText.value = 'Detection error: $e';
    } finally {
      isProcessing.value = false;
    }
  }

  // ─────────────────────────────────────────────
  //  Step 1 → Step 2: Move to Quiz
  // ─────────────────────────────────────────────
  void proceedToQuiz() {
    if (facialEmotion.value.isEmpty && errorText.value.isEmpty) return;
    // Even if facial failed, we allow quiz
    errorText.value = '';
    currentStep.value = DetectionStep.quiz;
  }

  // ─────────────────────────────────────────────
  //  Quiz Selections
  // ─────────────────────────────────────────────
  void selectSelfMood(int index) => selfMoodIndex.value = index;
  void selectSleep(int index) => sleepIndex.value = index;
  void selectEnergy(int index) => energyIndex.value = index;

  bool get isQuizComplete =>
      selfMoodIndex.value >= 0 &&
      sleepIndex.value >= 0 &&
      energyIndex.value >= 0;

  // ─────────────────────────────────────────────
  //  Step 2 → Step 3: Calculate Combined Mood
  // ─────────────────────────────────────────────
  void calculateAndShowResult() {
    if (!isQuizComplete) {
      Get.snackbar(
        'Incomplete',
        'Please answer all 3 questions before continuing.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // ── Facial score (1-5) ─────────────────────
    // Map detected emotion to 1-5 scale
    final emotionMood =
        _emotionToMood[facialEmotion.value.toLowerCase()] ?? 'Neutral';
    final facialScore = _moodToScore(emotionMood).toDouble();

    // ── Self-report score (1-5) ─────────────────
    final selfScore = (selfMoodIndex.value + 1).toDouble();

    // ── Physical score (sleep + energy average, 1-5) ─
    final sleepScore = (sleepIndex.value + 1).toDouble();
    final energyScore = (energyIndex.value + 1).toDouble();
    final physicalScore = (sleepScore + energyScore) / 2.0;

    // ── Weighted final ──────────────────────────
    // Facial: 30%  |  Self-report: 50%  |  Physical: 20%
    double weighted;
    if (facialEmotion.value.isEmpty) {
      // Facial failed — redistribute weight to self-report
      weighted = (selfScore * 0.70) + (physicalScore * 0.30);
    } else {
      weighted =
          (facialScore * 0.30) + (selfScore * 0.50) + (physicalScore * 0.20);
    }

    finalScore.value = weighted;
    final mood = _scoreToMood(weighted);
    finalMood.value = mood;
    moodReason.value = _buildReason(
      facialEmotion.value,
      selfMoodIndex.value,
      sleepIndex.value,
      energyIndex.value,
      mood,
    );

    currentStep.value = DetectionStep.result;
  }

  // ─────────────────────────────────────────────
  //  Step 3: Save to Firestore / MoodController
  // ─────────────────────────────────────────────
  Future<void> saveMoodToApp() async {
    if (finalMood.value.isEmpty) return;

    isProcessing.value = true;
    try {
      final triggers = _buildTriggers();
      final note =
          'Detected via Image Analysis. '
          'Facial: ${facialEmotion.value.isEmpty ? "N/A" : facialEmotion.value} '
          '(${(facialConfidence.value * 100).toStringAsFixed(0)}%). '
          'Self-report: ${selfMoodOptions[selfMoodIndex.value]}. '
          'Sleep: ${sleepOptions[sleepIndex.value]}. '
          'Energy: ${energyOptions[energyIndex.value]}.';

      final newMood = MoodModel(
        mood: finalMood.value,
        triggers: triggers,
        notes: note,
        date: DateTime.now(),
      );

      final user = _auth.currentUser;
      if (user != null) {
        await _firestore
            .collection('users')
            .doc(user.uid)
            .collection('moods')
            .add(newMood.toFirestore());
      } else {
        final moodController = Get.isRegistered<MoodController>()
            ? Get.find<MoodController>()
            : Get.put(MoodController());
        moodController.moodHistory.add(newMood);
      }

      isSaved.value = true;
      Get.snackbar(
        '✅ Mood Saved',
        '${finalMood.value} has been added to your mood history.',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } catch (e) {
      Get.snackbar(
        'Save Failed',
        'Could not save mood: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isProcessing.value = false;
    }
  }

  // ─────────────────────────────────────────────
  //  Reset / Try Again
  // ─────────────────────────────────────────────
  void reset() {
    selectedImage.value = null;
    currentStep.value = DetectionStep.idle;
    _resetState();
  }

  // ─────────────────────────────────────────────
  //  Helper: Score conversions
  // ─────────────────────────────────────────────
  int _moodToScore(String mood) {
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

  String _scoreToMood(double score) {
    if (score <= 1.5) return 'Very Sad';
    if (score <= 2.5) return 'Sad';
    if (score <= 3.5) return 'Neutral';
    if (score <= 4.5) return 'Happy';
    return 'Very Happy';
  }

  // ─────────────────────────────────────────────
  //  Helper: Build reason text
  // ─────────────────────────────────────────────
  String _buildReason(
    String facial,
    int selfIdx,
    int sleepIdx,
    int energyIdx,
    String finalMoodResult,
  ) {
    final List<String> parts = [];

    if (facial.isNotEmpty) {
      parts.add('Your face showed ${facial.toLowerCase()} expression');
    }

    final selfLabel = selfMoodOptions[selfIdx].replaceAll(
      RegExp(r'^\S+\s'),
      '',
    );
    parts.add('you described feeling $selfLabel');

    if (sleepIdx <= 1) {
      parts.add('poor sleep was detected');
    } else if (sleepIdx >= 3) {
      parts.add('good sleep was noted');
    }

    if (energyIdx <= 1) {
      parts.add('low energy levels were reported');
    } else if (energyIdx >= 3) {
      parts.add('good energy levels were noted');
    }

    if (parts.isEmpty)
      return 'Based on your inputs, overall mood is $finalMoodResult.';

    final joined = parts.join(', ');
    return '${joined[0].toUpperCase()}${joined.substring(1)}.';
  }

  // ─────────────────────────────────────────────
  //  Helper: Build trigger list
  // ─────────────────────────────────────────────
  List<String> _buildTriggers() {
    final triggers = <String>['Image Analysis'];

    if (sleepIndex.value <= 1) triggers.add('Sleep');
    if (energyIndex.value <= 1) triggers.add('Fatigue');

    final selfLabel = selfMoodOptions[selfMoodIndex.value].toLowerCase();
    if (selfLabel.contains('sad')) triggers.add('Emotional');
    if (selfLabel.contains('happy')) triggers.add('Positive');

    return triggers;
  }

  // ─────────────────────────────────────────────
  //  Getters for UI
  // ─────────────────────────────────────────────
  Color get finalMoodColor {
    switch (finalMood.value) {
      case 'Very Sad':
        return const Color(0xFFF43F5E);
      case 'Sad':
        return const Color(0xFFFF7E5F);
      case 'Neutral':
        return const Color(0xFFFFB547);
      case 'Happy':
        return const Color(0xFF10B981);
      case 'Very Happy':
        return const Color(0xFF7C3AED);
      default:
        return const Color(0xFF8B9CC8);
    }
  }

  String get finalMoodEmoji {
    switch (finalMood.value) {
      case 'Very Sad':
        return '😢';
      case 'Sad':
        return '😕';
      case 'Neutral':
        return '😐';
      case 'Happy':
        return '🙂';
      case 'Very Happy':
        return '😄';
      default:
        return '😐';
    }
  }

  String get facialMoodDisplay {
    if (facialEmotion.value.isEmpty) return 'Not detected';
    final mapped =
        _emotionToMood[facialEmotion.value.toLowerCase()] ??
        facialEmotion.value;
    final conf = (facialConfidence.value * 100).toStringAsFixed(0);
    return '$mapped ($conf%)';
  }
}
