import 'package:mindcare_chatbot/models/activity_tag_model.dart';
import 'package:flutter/material.dart';

class ExerciseCardModel {
  final String title;
  final String description;
  final String imagePath;
  final double sliderValue;
  final String sliderLabel;
  final String time;
  final List<ActivityTag> tags;
  final String? cloudinaryUrl;

  ExerciseCardModel({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.sliderValue,
    required this.sliderLabel,
    required this.time,
    required this.tags,
    this.cloudinaryUrl,
  });

  factory ExerciseCardModel.fromFirestore(Map<String, dynamic> data) {
    // Keys trim karo — spaces hata do
    final cleanData = data.map((key, value) => MapEntry(key.trim(), value));

    List<ActivityTag> parsedTags = [];
    if (cleanData['tags'] != null) {
      for (var tag in cleanData['tags']) {
        parsedTags.add(
          ActivityTag(
            name: tag['name']?.toString().trim() ?? '',
            bgColor: _colorFromHex(tag['colorHex'] ?? 'blue'),
          ),
        );
      }
    }

    return ExerciseCardModel(
      title: cleanData['title']?.toString().trim() ?? '',
      description: cleanData['description']?.toString().trim() ?? '',
      imagePath:
          cleanData['imagePath']?.toString().trim() ??
          'assets/images/MindCare logo.png',
      sliderValue: (cleanData['sliderValue'] ?? 0.5).toDouble(),
      sliderLabel: cleanData['sliderLabel']?.toString().trim() ?? 'complete',
      time: cleanData['time']?.toString().trim() ?? '5 min',
      cloudinaryUrl: cleanData['cloudinaryUrl']?.toString().trim() ?? '',
      tags: parsedTags,
    );
  }

  static Color _colorFromHex(String name) {
    switch (name) {
      case 'blue':
        return Colors.blue.withOpacity(0.2);
      case 'green':
        return Colors.green.withOpacity(0.2);
      case 'purple':
        return Colors.purple.withOpacity(0.2);
      case 'orange':
        return Colors.orange.withOpacity(0.2);
      default:
        return Colors.black12;
    }
  }
}
