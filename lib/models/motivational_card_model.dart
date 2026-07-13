// models/motivational_card_model.dart
import 'package:flutter/material.dart';

class MotivationalCardModel {
  final String id; // unique identifier
  final String title;
  final String description;
  final String tag;
  final List<Color> gradientColors;

  MotivationalCardModel({
    required this.id,
    required this.title,
    required this.description,
    required this.tag,
    required this.gradientColors,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'tag': tag,
    'gradientColors': gradientColors.map((e) => e.value).toList(),
  };

  factory MotivationalCardModel.fromJson(Map<String, dynamic> json) {
    return MotivationalCardModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      tag: json['tag'],
      gradientColors: (json['gradientColors'] as List)
          .map((e) => Color(e))
          .toList(),
    );
  }
}
