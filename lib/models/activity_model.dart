import 'package:flutter/material.dart';
import 'activity_tag_model.dart';

class ActivityModel {
  final String title;
  final String description;
  final String imagePath;
  final List<ActivityTag> tags;
  final String time;

  ActivityModel({
    required this.title,
    required this.description,
    required this.imagePath,
    required this.tags,
    required this.time,
  });
}
